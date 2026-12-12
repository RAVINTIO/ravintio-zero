#!/usr/bin/env node
// Resolves conflicts in the shared docs on a list during a merge in progress (0000840, ADR-0397).
//
// Usage (module): resolveSharedDocs({ root, files, paths }) -> the list of paths it resolved and staged.
//   root   the repository folder with a merge in progress. Default is the current folder.
//   files  the repo-relative paths the resolver may touch. Default is SHARED_DOCS from shared-files.mjs.
//   paths  the conflicted paths to resolve. Default is every path that `git ls-files -u` reports.
//
// In the merge, "ours" (stage 2) is the PR side and "theirs" (stage 3) is the base side.
//
// The resolver accepts:
//   - A hunk where each side only adds lines to the base. The result keeps the base lines, then the lines
//     the PR side added, then the lines the base side added.
//   - In a component.yml, a hunk that holds only the top-level `version` line. The higher semver wins.
//   - In a component.yml, a hunk that holds only items of one block list. The result keeps each item once.
//
// The resolver throws, and changes no file and stages nothing, on every other form:
//   - A conflicted path that is not on the list. The match is exact string equality on the path from
//     `git ls-files -u`. The resolver expands no glob, trims no prefix, and folds no case.
//   - A path that is a symlink, in any stage or in the working tree.
//   - A path that is missing from the PR side or the base side.
//   - A content line that is itself a conflict marker.
//   - A hunk where both sides change the same base line, or one side removes a base line.
//   - In a component.yml, a hunk in any field other than `version` or a block list. The error names the field.
// Every error names the file. A hunk error also names the line.
//
// Every git call takes an argument array. The module treats file text as data and never runs it.

import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { SHARED_DOCS } from './shared-files.mjs';

const MAX_BUFFER = 64 * 1024 * 1024;
const SYMLINK_MODE = '120000';
const MARKER = /^(<{7}|>{7}|\|{7})( |$)|^={7}$/;
const VERSION_LINE = /^version:[ \t]*["']?(\d+)\.(\d+)\.(\d+)["']?[ \t]*$/;
const LIST_ITEM = /^[ \t]*- \S/;
const KEY_LINE = /^([ \t]*)([A-Za-z_][\w-]*):/;

function git(root, args) {
  const result = spawnSync('git', ['-C', root, ...args], { encoding: 'utf8', maxBuffer: MAX_BUFFER });
  if (result.error) throw new Error(`git ${args[0]} failed: ${result.error.message}`);
  return result;
}

function gitOut(root, args) {
  const result = git(root, args);
  if (result.status !== 0) throw new Error(`git ${args[0]} failed: ${result.stderr.trim()}`);
  return result.stdout;
}

/** True when `file` equals one list entry exactly. No glob, no prefix trim, no case fold. */
export function isListed(file, files) {
  return typeof file === 'string' && files.some((entry) => entry === file);
}

/** The unmerged index entries as a map from path to { stage: mode }. */
function unmerged(root) {
  const map = new Map();
  for (const record of gitOut(root, ['ls-files', '-u', '-z']).split('\0')) {
    if (record === '') continue;
    const tab = record.indexOf('\t');
    const [mode, , stage] = record.slice(0, tab).split(' ');
    const file = record.slice(tab + 1);
    if (!map.has(file)) map.set(file, {});
    map.get(file)[stage] = mode;
  }
  return map;
}

function stageText(root, stage, file) {
  const result = git(root, ['show', `:${stage}:${file}`]);
  return result.status === 0 ? result.stdout : '';
}

/** True when `extra` can be made from `base` by adding lines only. Returns the added lines, or null. */
function additionsOver(base, side) {
  const added = [];
  let i = 0;
  for (const line of side) {
    if (i < base.length && line === base[i]) i++;
    else added.push(line);
  }
  return i === base.length ? added : null;
}

function unique(lines) {
  return [...new Set(lines)];
}

function semver(line) {
  const match = VERSION_LINE.exec(line);
  return match ? match.slice(1, 4).map(Number) : null;
}

function higher(a, b) {
  for (let i = 0; i < 3; i++) if (a[i] !== b[i]) return a[i] > b[i];
  return true;
}

/** The dotted field name of the nearest key line at or before the end of `lines`. */
function fieldAt(lines, firstHunkLine) {
  const stack = [];
  const scan = firstHunkLine === undefined ? lines : [...lines, firstHunkLine];
  for (const line of scan) {
    const match = KEY_LINE.exec(line);
    if (!match) continue;
    const indent = match[1].length;
    while (stack.length > 0 && stack[stack.length - 1].indent >= indent) stack.pop();
    stack.push({ indent, key: match[2] });
  }
  return stack.map((entry) => entry.key).join('.') || '(top of file)';
}

/** Resolve one yml hunk. Returns the lines to keep, or throws. */
function resolveYmlHunk(file, hunk, before, lineNo) {
  const all = [...hunk.ours, ...hunk.base, ...hunk.theirs];
  const keyLine = all.find((line) => KEY_LINE.test(line));
  const field = fieldAt(before, keyLine);
  const where = `${file}:${lineNo}`;
  if (field === 'version' && hunk.ours.length === 1 && hunk.theirs.length === 1 && hunk.base.length <= 1) {
    const ours = semver(hunk.ours[0]);
    const theirs = semver(hunk.theirs[0]);
    if (ours && theirs && (hunk.base.length === 0 || semver(hunk.base[0]))) {
      return [higher(ours, theirs) ? hunk.ours[0] : hunk.theirs[0]];
    }
  }
  if (all.length > 0 && all.every((line) => LIST_ITEM.test(line))) {
    const oursAdded = additionsOver(hunk.base, hunk.ours);
    const theirsAdded = additionsOver(hunk.base, hunk.theirs);
    if (oursAdded && theirsAdded) return unique([...hunk.base, ...oursAdded, ...theirsAdded]);
  }
  throw new Error(`${where}: the resolver does not handle a change in the field ${field}`);
}

function resolveTextHunk(file, hunk, lineNo) {
  const oursAdded = additionsOver(hunk.base, hunk.ours);
  const theirsAdded = additionsOver(hunk.base, hunk.theirs);
  if (oursAdded === null || theirsAdded === null) {
    throw new Error(`${file}:${lineNo}: both sides change a line, or a side removes one, so the resolver stops`);
  }
  return [...hunk.base, ...oursAdded, ...theirsAdded];
}

/** Merge three stage texts with git merge-file --diff3 and resolve each hunk. Returns the new text. */
function mergeText(file, texts) {
  const parent = process.env.RAVINTIO_STEP_TMP || os.tmpdir();
  const dir = fs.mkdtempSync(path.join(parent, 'shared-doc-'));
  try {
    const names = ['ours', 'base', 'theirs'];
    names.forEach((name, i) => fs.writeFileSync(path.join(dir, name), texts[i]));
    const merged = spawnSync('git', ['merge-file', '-p', '--diff3', ...names.flatMap((n) => ['-L', n]), ...names.map((n) => path.join(dir, n))], { encoding: 'utf8', maxBuffer: MAX_BUFFER });
    if (merged.status === null || merged.status < 0 || merged.status > 127) throw new Error(`${file}: git merge-file failed`);
    const isYml = path.posix.basename(file) === 'component.yml';
    const out = [];
    let section = 'text';
    let hunk = null;
    let hunkLine = 0;
    for (const line of merged.stdout.split('\n')) {
      if (section === 'text' && line.startsWith('<<<<<<< ')) {
        section = 'ours';
        hunk = { ours: [], base: [], theirs: [] };
        hunkLine = out.length + 1;
        continue;
      }
      if (section !== 'text' && line.startsWith('||||||| ')) { section = 'base'; continue; }
      if (section !== 'text' && line === '=======') { section = 'theirs'; continue; }
      if (section !== 'text' && line.startsWith('>>>>>>> ')) {
        out.push(...(isYml ? resolveYmlHunk(file, hunk, out, hunkLine) : resolveTextHunk(file, hunk, hunkLine)));
        section = 'text';
        continue;
      }
      if (section === 'text') out.push(line);
      else hunk[section].push(line);
    }
    return out.join('\n');
  } finally {
    fs.rmSync(dir, { recursive: true, force: true });
  }
}

/**
 * Resolve the listed conflicts of the merge in progress and stage each file.
 * Throws, and changes no file, if any conflicted path is off the list or any hunk is not safe.
 */
export function resolveSharedDocs({ root = process.cwd(), files = SHARED_DOCS, paths } = {}) {
  const conflicts = unmerged(root);
  const targets = paths === undefined ? [...conflicts.keys()] : paths;
  const unlisted = targets.filter((file) => !isListed(file, files));
  if (unlisted.length > 0) throw new Error(`conflict in ${unlisted.join(', ')}, which the resolver does not list`);
  const results = [];
  for (const file of targets) {
    const stages = conflicts.get(file);
    if (!stages) throw new Error(`${file}: the path is not in conflict`);
    if (Object.values(stages).includes(SYMLINK_MODE)) throw new Error(`${file}: the path is a symlink`);
    const abs = path.join(root, file);
    const stat = fs.lstatSync(abs, { throwIfNoEntry: false });
    if (stat && stat.isSymbolicLink()) throw new Error(`${file}: the path is a symlink`);
    if (!stages['2'] || !stages['3']) throw new Error(`${file}: a side deleted the file`);
    const texts = [2, 1, 3].map((stage) => stageText(root, stage, file));
    texts.forEach((text) => {
      const lineNo = text.split('\n').findIndex((line) => MARKER.test(line));
      if (lineNo >= 0) throw new Error(`${file}:${lineNo + 1}: a content line is a conflict marker`);
    });
    results.push({ file, text: mergeText(file, texts) });
  }
  for (const { file, text } of results) {
    fs.writeFileSync(path.join(root, file), text);
    gitOut(root, ['add', '--', file]);
  }
  return results.map((r) => r.file);
}
