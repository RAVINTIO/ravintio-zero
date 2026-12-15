#!/usr/bin/env node
// Renumbers an ADR or a backlog entry that two merged steps added under one id (0000485, ADR-0312).
//
// Usage (command): node id-collisions.mjs [--root dir] [--ours ref --theirs ref]
//   With no refs, it reads HEAD and MERGE_HEAD during a merge, and otherwise the two parents of a merge
//   commit at HEAD. It prints one `renumbered:` line for each change, or `renumbered: none`. It stages
//   every change and never commits. Exit 0 after a read of both refs, 2 on bad usage or a refused state,
//   and 1 if the renumber fails (0000748). After the `renumbered:` lines it prints one line for each
//   `warning: {file}:{line}: still holds {id}`, `skipped: {kind} {id}`, and `unresolved: {kind} {id}: {reason}`.
//   An unresolved collision makes the exit code 1 and its line is the last line (0000884).
//
// Usage (module): renumberCollisions({ root, ours, theirs }) -> [{ kind, from, to }] with three more properties:
//   warnings    [{ file, line, id }], the added Markdown lines that still hold an old id
//   skipped     [{ kind, from }], the collisions whose PR file the agent already renamed
//   unresolved  [{ kind, from, reason }], the collisions that `git mv` could not fix
//   root    the repository folder with the base merge done. Default is the current folder.
//   ours    the PR head before the merge. Default is HEAD^1.
//   theirs  the base head. Default is HEAD^2.
//
// Parallel steps reserve ids from the counter on their own branch, so two steps can add
// docs/adr/0301-a.md and docs/adr/0301-b.md. Git sees no conflict on files with different names.
// For each such PR file, the module gives it the next free id, renames it, and fixes the lines that the
// PR wrote. It raises the counter and rebuilds the backlog index. It stages every change and never
// commits. The caller commits. With no collision it changes nothing and returns [].
// Every git call takes an argument array and reads each path as a literal, so a file name such as
// docs/[ab].md matches itself only (0000883). The PR lines are rewritten in Markdown files only.
// The command requires --ours to be HEAD or an ancestor of HEAD.
// The module treats file text as data.

import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const ADR_FILE = /^docs\/adr\/(\d{4,7})-([^/]+)\.md$/;
const BACKLOG_FILE = /^plan\/backlog\/(\d{7})-([^/]+)\/.+$/;
const ADR_COUNTER = 'docs/adr/.next-id';
const BACKLOG_COUNTER = 'plan/backlog/.next-id';
const BACKLOG_INDEX = 'plan/backlog/index.md';
const MAX_TEXT_BYTES = 1024 * 1024;

function git(root, args, allowFail = false) {
  const result = spawnSync('git', ['-C', root, '--literal-pathspecs', ...args], { encoding: 'utf8', maxBuffer: 64 * 1024 * 1024 });
  if (result.error) throw new Error(`git ${args[0]} failed: ${result.error.message}`);
  if (result.status !== 0 && !allowFail) throw new Error(`git ${args[0]} failed: ${result.stderr.trim()}`);
  return result;
}

const lines = (text) => text.split('\0').filter((l) => l !== '');

function readCounter(root, file) {
  try {
    const text = fs.readFileSync(path.join(root, file), 'utf8').trim();
    return /^\d+$/.test(text) ? text : null;
  } catch {
    return null;
  }
}

function escapeRe(text) {
  return text.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

function readText(root, file) {
  const full = path.join(root, file);
  try {
    const stat = fs.lstatSync(full);
    if (!stat.isFile() || stat.size > MAX_TEXT_BYTES) return null;
    const text = fs.readFileSync(full, 'utf8');
    return text.includes('\0') ? null : text;
  } catch {
    return null;
  }
}

/** The set of lines that the PR added to a file since the merge base. */
function addedLines(root, base, ours, file) {
  const diff = git(root, ['diff', '-U0', '--no-color', '--no-renames', base, ours, '--', file], true).stdout;
  const added = new Set();
  for (const line of diff.split('\n')) {
    if (line.startsWith('+') && !line.startsWith('+++')) added.add(line.slice(1));
  }
  return added;
}

/**
 * Apply `replace` to every line when `only` is null, or to the lines in `only`. `miss` receives the number of each
 * added line that `replace` leaves unchanged and that still holds the old id (0000800).
 */
function rewrite(root, file, only, replace, miss = null) {
  const text = readText(root, file);
  if (text === null) return false;
  const next = text.split('\n').map((line, i) => {
    if (only !== null && !only.has(line)) return line;
    const done = replace(line);
    if (miss && done === line && miss(line)) miss.report(i + 1);
    return done;
  }).join('\n');
  if (next === text) return false;
  fs.writeFileSync(path.join(root, file), next);
  return true;
}

function writeCounter(root, file, value, width) {
  fs.writeFileSync(path.join(root, file), `${String(value).padStart(width, '0')}\n`);
}

/** Collisions of one kind: PR files whose id another tree file also holds. Returns [{ id, slug, files }]. */
function findCollisions(treeFiles, addedFiles, pattern) {
  const byId = new Map();
  for (const file of treeFiles) {
    const m = pattern.exec(file);
    if (!m) continue;
    const key = pattern === ADR_FILE ? file : `${m[1]}-${m[2]}`;
    if (!byId.has(m[1])) byId.set(m[1], new Set());
    byId.get(m[1]).add(key);
  }
  const mine = new Map();
  for (const file of addedFiles) {
    const m = pattern.exec(file);
    if (!m) continue;
    const key = pattern === ADR_FILE ? file : `${m[1]}-${m[2]}`;
    if (!mine.has(key)) mine.set(key, { id: m[1], slug: m[2], files: [] });
    mine.get(key).files.push(file);
  }
  return [...mine.values()]
    .filter((entry) => [...byId.get(entry.id)].some((key) => !mine.has(key)))
    .sort((a, b) => (a.id + a.slug).localeCompare(b.id + b.slug));
}

/**
 * Renumber the colliding ADRs and backlog entries that the PR added. Returns one record per change.
 * Throws, and leaves the staged state for the caller to abort, if git fails.
 */
export function renumberCollisions({ root = process.cwd(), ours, theirs } = {}) {
  const oursRef = ours ?? 'HEAD^1';
  const theirsRef = theirs ?? 'HEAD^2';
  if (git(root, ['rev-parse', '-q', '--verify', theirsRef], true).status !== 0) return [];
  const base = git(root, ['merge-base', oursRef, theirsRef]).stdout.trim();
  const added = lines(git(root, ['diff', '-z', '--no-renames', '--name-only', '--diff-filter=A', base, oursRef]).stdout);
  // A source file can hold an id that means something else, so only Markdown gets the line rewrite.
  const changed = lines(git(root, ['diff', '-z', '--no-renames', '--name-only', '--diff-filter=AM', base, oursRef]).stdout)
    .filter((file) => file.endsWith('.md'));
  const tree = lines(git(root, ['ls-files', '-z']).stdout);
  const changes = [];
  changes.warnings = [];
  changes.skipped = [];
  changes.unresolved = [];
  const touched = new Set();
  const inTree = new Set(tree);
  /** A line test for `rewrite` that records a warning for each added line that still holds the old id. */
  const missed = (file, from, re) => {
    const test = (line) => new RegExp(re.source).test(line);
    test.report = (line) => changes.warnings.push({ file, line, id: from });
    return test;
  };

  const adrCounter = readCounter(root, ADR_COUNTER);
  const adrCounterWidth = adrCounter ? adrCounter.length : 0;
  let adrWidth = adrCounterWidth;
  const adrCollisions = findCollisions(tree, added, ADR_FILE);
  if (adrCollisions.length > 0) {
    let next = Math.max(adrCounter ? Number(adrCounter) : 0, ...tree.map((f) => (ADR_FILE.exec(f) ? Number(ADR_FILE.exec(f)[1]) + 1 : 0)));
    for (const entry of adrCollisions) {
      const from = entry.id;
      const oldFile = entry.files[0];
      if (!inTree.has(oldFile)) {
        changes.skipped.push({ kind: 'adr', from });
        continue;
      }
      const to = String(next).padStart(from.length, '0');
      const newFile = `docs/adr/${to}-${entry.slug}.md`;
      try {
        git(root, ['mv', '--', oldFile, newFile]);
      } catch (e) {
        changes.unresolved.push({ kind: 'adr', from, reason: e.message.replace(/^git mv failed: (fatal: )?/, '') });
        continue;
      }
      next++;
      adrWidth = Math.max(adrWidth, to.length);
      const slugOld = new RegExp(`(?<!\\d)${from}-${escapeRe(entry.slug)}`, 'g');
      const numRef = new RegExp(`ADR([- ])(0*)${Number(from)}(?!\\d)`, 'g');
      const missRe = new RegExp(`(?<!\\d)${from}(?!\\d)`);
      const title = new RegExp(`^(title: "ADR )(0*)${Number(from)}(:)`);
      const titleId = (pad) => (pad === '' ? String(Number(to)) : to);
      const replace = (line) => line.replace(slugOld, `${to}-${entry.slug}`).replace(numRef, (_m, sep, pad) => `ADR${sep}${pad === '' ? String(Number(to)) : to}`).replace(title, (_m, head, pad, tail) => `${head}${titleId(pad)}${tail}`);
      rewrite(root, newFile, null, replace);
      touched.add(newFile);
      for (const file of changed) {
        if (file === oldFile || file === newFile || file === BACKLOG_INDEX || file === ADR_COUNTER) continue;
        const only = addedLines(root, base, oursRef, file);
        const miss = missed(file, from, missRe);
        if (only.size > 0 && rewrite(root, file, only, replace, miss)) touched.add(file);
      }
      changes.push({ kind: 'adr', from, to });
    }
    writeCounter(root, ADR_COUNTER, next, adrWidth);
    touched.add(ADR_COUNTER);
  }

  const backlogCounter = readCounter(root, BACKLOG_COUNTER);
  const backlogWidth = backlogCounter ? backlogCounter.length : 7;
  const backlogCollisions = findCollisions(tree, added, BACKLOG_FILE);
  if (backlogCollisions.length > 0) {
    const highest = Math.max(0, ...tree.map((f) => (BACKLOG_FILE.exec(f) ? Number(BACKLOG_FILE.exec(f)[1]) + 1 : 0)));
    let next = Math.max(backlogCounter ? Number(backlogCounter) : 0, highest);
    for (const entry of backlogCollisions) {
      const from = entry.id;
      const to = String(next).padStart(backlogWidth, '0');
      const oldDir = `plan/backlog/${from}-${entry.slug}`;
      const newDir = `plan/backlog/${to}-${entry.slug}`;
      if (!entry.files.some((f) => inTree.has(f))) {
        changes.skipped.push({ kind: 'backlog', from });
        continue;
      }
      try {
        git(root, ['mv', '--', oldDir, newDir]);
      } catch (e) {
        changes.unresolved.push({ kind: 'backlog', from, reason: e.message.replace(/^git mv failed: (fatal: )?/, '') });
        continue;
      }
      next++;
      const idRef = new RegExp(`(?<!\\d)${from}(?!\\d)`, 'g');
      const replace = (line) => line.replace(idRef, to);
      for (const file of entry.files) {
        const moved = file.replace(oldDir, newDir);
        rewrite(root, moved, null, replace);
        touched.add(moved);
      }
      for (const file of changed) {
        if (file.startsWith(`${oldDir}/`) || file === BACKLOG_INDEX || file === BACKLOG_COUNTER) continue;
        const only = addedLines(root, base, oursRef, file);
        const miss = missed(file, from, idRef);
        if (only.size > 0 && rewrite(root, file, only, replace, miss)) touched.add(file);
      }
      changes.push({ kind: 'backlog', from, to });
    }
    writeCounter(root, BACKLOG_COUNTER, next, backlogWidth);
    touched.add(BACKLOG_COUNTER);
    const index = spawnSync(process.execPath, [path.join(HERE, 'backlog-index.mjs'), '--root', root], { encoding: 'utf8' });
    if (index.status !== 0) throw new Error(`${BACKLOG_INDEX}: backlog-index failed: ${(index.stderr || index.stdout).trim()}`);
    touched.add(BACKLOG_INDEX);
  }

  if (touched.size > 0) git(root, ['add', '-A', '--', ...touched]);
  return changes;
}

const USAGE = 'usage: id-collisions.mjs [--root dir] [--ours ref --theirs ref]';

function refuse(message) {
  process.stderr.write(`id-collisions: ${message}\n`);
  process.exit(2);
}

function parseArgs(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i += 2) {
    const key = { '--root': 'root', '--ours': 'ours', '--theirs': 'theirs' }[argv[i]];
    if (!key || argv[i + 1] === undefined) refuse(USAGE);
    opts[key] = argv[i + 1];
  }
  if ((opts.ours === undefined) !== (opts.theirs === undefined)) refuse(`pass both --ours and --theirs, or neither. ${USAGE}`);
  return opts;
}

/** The commit id of a ref, or null. The ref is never read as an option. */
function commitOf(root, ref) {
  const r = git(root, ['rev-parse', '-q', '--verify', '--end-of-options', `${ref}^{commit}`], true);
  return r.status === 0 ? r.stdout.trim() : null;
}

/** The two sides of the base merge. Refuses when no merge can be read. */
function mergeSides(root, opts) {
  let { ours, theirs } = opts;
  if (ours === undefined) {
    if (commitOf(root, 'MERGE_HEAD')) [ours, theirs] = ['HEAD', 'MERGE_HEAD'];
    else if (commitOf(root, 'HEAD^2')) [ours, theirs] = ['HEAD^1', 'HEAD^2'];
    else refuse('HEAD is not a merge commit and no merge is in progress. Pass --ours and --theirs.');
  }
  const sides = { ours: commitOf(root, ours), theirs: commitOf(root, theirs) };
  if (!sides.ours) refuse('the --ours ref does not resolve to a commit');
  if (!sides.theirs) refuse('the --theirs ref does not resolve to a commit');
  if (git(root, ['merge-base', '--is-ancestor', sides.ours, 'HEAD'], true).status !== 0) {
    refuse('the --ours ref must be HEAD or an ancestor of HEAD');
  }
  return sides;
}

function main() {
  const opts = parseArgs(process.argv.slice(2));
  const top = git(opts.root ?? process.cwd(), ['rev-parse', '--show-toplevel'], true);
  if (top.status !== 0) refuse('the root is not a git repository');
  const root = top.stdout.trim();
  if (git(root, ['ls-files', '-u']).stdout !== '') refuse('the index holds unmerged files. Resolve them first.');
  const changes = renumberCollisions({ root, ...mergeSides(root, opts) });
  if (changes.length === 0) process.stdout.write('renumbered: none\n');
  for (const c of changes) process.stdout.write(`renumbered: ${c.kind} ${c.from} -> ${c.to}\n`);
  if (changes.length > 0) process.stdout.write('The changes are staged. Commit them before the push.\n');
  for (const w of changes.warnings) process.stdout.write(`warning: ${w.file}:${w.line}: still holds ${w.id}\n`);
  for (const k of changes.skipped) process.stdout.write(`skipped: ${k.kind} ${k.from}\n`);
  for (const u of changes.unresolved) process.stdout.write(`unresolved: ${u.kind} ${u.from}: ${u.reason}\n`);
  if (changes.unresolved.length > 0) process.exitCode = 1;
}

// Both paths are resolved, so a run through a symlink still runs the command.
function isCommand() {
  try {
    return fs.realpathSync(process.argv[1]) === fs.realpathSync(fileURLToPath(import.meta.url));
  } catch {
    return false;
  }
}

if (isCommand()) {
  try {
    main();
  } catch (e) {
    process.stderr.write(`id-collisions: ${e.message}\n`);
    process.exit(1);
  }
}
