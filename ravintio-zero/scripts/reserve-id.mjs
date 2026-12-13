#!/usr/bin/env node
// Reserves a block of ids from a counter file under an exclusive lock (0000199).
//
// Usage: node reserve-id.mjs [qty] [--file path] [--init] [--commit]
//   qty     how many ids to reserve, 1 to 1000. Default 1.
//   --file  the counter file. Default plan/backlog/.next-id under the current folder.
//   --init  if the counter is missing, create it from the highest id in the
//           backlog, archive, changelog, and roadmap folders beside it, plus one.
//   --commit  after the reservation, commit the counter file alone (0000247).
//             It refuses on a branch that starts with initiative/ (0000352).
//
// In an active initiative, the block starts at the higher of the local counter
// and the same counter on the initiative branch on origin (0000738, ADR-0383).
// The read writes no ref and no FETCH_HEAD. If origin can't be read, the script
// warns on stderr and uses the local counter. The read needs a remote.origin.url value,
// and it passes --upload-pack so a config value runs no command (0000883).
//
// The block also starts above the same counter in each other worktree of the repo
// (0000883). The script reads a regular file of at most 64 bytes that holds a
// number, never through a link. It warns on stderr and skips any other file.
//
// Prints one id per line and exits 0. On any failure it prints one line to
// stderr and exits 1. A failure before the counter write leaves the counter as
// it was. A failed --commit keeps the new counter value, so no id is reused.

import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { INITIATIVE_BRANCH, COUNTER_VALUE, GIT_GUARDS, GIT_REPO_VARS, UPLOAD_PACK, branchLine } from './initiative-branch.mjs';

const MAX_QTY = 1000;
const LOCK_WAIT_MS = 5000;
const LOCK_POLL_MS = 20;
const REMOTE_TIMEOUT_MS = 30000;
const CHART = path.join('plan', 'current-initiative', 'initiative.md');
const MAX_CHART_BYTES = 1024 * 1024;
const MAX_COUNTER_BYTES = 64;

function fail(message) {
  process.stderr.write(`reserve-id: ${message}\n`);
  process.exit(1);
}

function parseArgs(argv) {
  const opts = { qty: 1, file: path.join('plan', 'backlog', '.next-id'), init: false, commit: false };
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === '--init') opts.init = true;
    else if (arg === '--commit') opts.commit = true;
    else if (arg === '--file') {
      if (i + 1 >= argv.length) fail('--file needs a path');
      opts.file = argv[++i];
    } else if (/^\d+$/.test(arg)) opts.qty = Number(arg);
    else fail(`quantity must be an integer from 1 to ${MAX_QTY}`);
  }
  if (opts.qty < 1 || opts.qty > MAX_QTY) fail(`quantity must be an integer from 1 to ${MAX_QTY}`);
  return opts;
}

function sleep(ms) {
  Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, ms);
}

function takeLock(lockPath) {
  const deadline = Date.now() + LOCK_WAIT_MS;
  for (;;) {
    try {
      return fs.openSync(lockPath, 'wx');
    } catch (err) {
      if (err.code !== 'EEXIST') fail(`could not take the lock at ${lockPath}: ${err.code}`);
      if (Date.now() >= deadline) fail(`the lock at ${lockPath} is held. If no reservation is running, remove it`);
      sleep(LOCK_POLL_MS);
    }
  }
}

function isSymlink(p) {
  try {
    return fs.lstatSync(p).isSymbolicLink();
  } catch {
    return false;
  }
}

// The highest leading number in a folder or file name under the plan folders beside the counter.
function highestId(planDir) {
  let highest = 0;
  for (const sub of ['backlog', '_archive', 'changelog', 'roadmap']) {
    let names = [];
    try {
      names = fs.readdirSync(path.join(planDir, sub));
    } catch {
      continue;
    }
    for (const name of names) {
      const m = /^(\d{7})(?:-|\.|$)/.exec(name);
      if (m) highest = Math.max(highest, Number(m[1]));
    }
  }
  return highest;
}

function warn(message) {
  process.stderr.write(`reserve-id: warning: ${message}. Using the local counter\n`);
}

function git(dir, args) {
  const env = { ...process.env, GIT_TERMINAL_PROMPT: '0' };
  for (const name of GIT_REPO_VARS) delete env[name];
  return execFileSync('git', [...GIT_GUARDS, ...args], { cwd: dir, stdio: 'pipe', timeout: REMOTE_TIMEOUT_MS, env }).toString();
}

// The branch that the chart of an active initiative names. null means no active initiative.
function initiativeBranch(root) {
  const chart = path.join(root, CHART);
  let text;
  try {
    // A link or a pipe could feed the read without end.
    const stat = fs.lstatSync(chart);
    if (!stat.isFile() || stat.size > MAX_CHART_BYTES) {
      warn('the initiative chart is not a regular file of a normal size');
      return null;
    }
    text = fs.readFileSync(chart, 'utf8');
  } catch {
    return null;
  }
  const front = /^\uFEFF?---\r?\n([\s\S]*?)\r?\n---/.exec(text);
  if (!front || !/^status:[ \t]*["']?active["']?[ \t]*(#.*)?\r?$/m.test(front[1])) return null;
  return branchLine(text);
}

// The text of this counter on the initiative branch on origin, or null when
// there is nothing to compare with (0000738).
function baseCounter(file) {
  let root;
  let inRepo;
  try {
    const dir = path.dirname(file);
    root = git(dir, ['rev-parse', '--show-toplevel']).trim();
    inRepo = `${git(dir, ['rev-parse', '--show-prefix']).trim()}${path.basename(file)}`;
  } catch {
    return null;
  }
  // Git runs from the root below, so the root must carry its own .git entry.
  if (!fs.existsSync(path.join(root, '.git'))) return null;
  const branch = initiativeBranch(root);
  if (branch === null) return null;
  if (!INITIATIVE_BRANCH.test(branch)) {
    warn('the initiative chart names no valid branch');
    return null;
  }
  // Without a URL, git reads a folder named origin as the remote.
  try {
    if (git(root, ['config', '--get', 'remote.origin.url']).trim() === '') throw new Error('no url');
  } catch {
    warn('the repo has no remote.origin.url');
    return null;
  }
  let text;
  try {
    const ref = `refs/heads/${branch}`;
    const tip = /^([0-9a-f]{40,64})\t/.exec(git(root, ['ls-remote', '--exit-code', UPLOAD_PACK, 'origin', ref]));
    if (!tip) throw new Error('no tip');
    // The empty --refmap and --no-write-fetch-head download objects and move nothing.
    git(root, ['fetch', '--quiet', '--no-tags', '--no-write-fetch-head', '--no-recurse-submodules', '--refmap=', UPLOAD_PACK, 'origin', ref]);
    if (git(root, ['ls-tree', tip[1], '--', inRepo]) === '') return null;
    text = git(root, ['cat-file', 'blob', `${tip[1]}:${inRepo}`]).trim();
  } catch {
    warn(`could not read ${branch} on origin`);
    return null;
  }
  if (!COUNTER_VALUE.test(text)) {
    warn(`the counter on ${branch} does not hold a number`);
    return null;
  }
  return text;
}

// The highest counter value among the other worktrees of the repo, as text, or null (0000883).
function siblingCounter(file) {
  let root;
  let inRepo;
  let listing;
  try {
    const dir = path.dirname(file);
    root = fs.realpathSync(git(dir, ['rev-parse', '--show-toplevel']).trim());
    inRepo = `${git(dir, ['rev-parse', '--show-prefix']).trim()}${path.basename(file)}`;
    listing = git(root, ['worktree', 'list', '--porcelain']);
  } catch {
    return null;
  }
  let highest = null;
  for (const line of listing.split('\n')) {
    if (!line.startsWith('worktree ')) continue;
    let tree;
    try {
      tree = fs.realpathSync(line.slice('worktree '.length).replace(/\r$/, ''));
    } catch {
      continue;
    }
    if (tree === root) continue;
    const counter = path.join(tree, inRepo);
    let text;
    try {
      const stat = fs.lstatSync(counter);
      // A link or a large file could feed the read from outside the tree.
      if (!stat.isFile() || stat.size > MAX_COUNTER_BYTES || !fs.realpathSync(counter).startsWith(tree + path.sep)) {
        warn(`the counter in ${tree} is not a regular file of a normal size`);
        continue;
      }
      text = fs.readFileSync(counter, 'utf8').trim();
    } catch (err) {
      if (err.code !== 'ENOENT') warn(`could not read the counter in ${tree}`);
      continue;
    }
    if (!COUNTER_VALUE.test(text)) {
      warn(`the counter in ${tree} does not hold a number`);
      continue;
    }
    if (highest === null || Number(text) > Number(highest)) highest = text;
  }
  return highest;
}

function writeCounter(file, value, width) {
  const tmp = `${file}.tmp-${process.pid}`;
  fs.writeFileSync(tmp, `${String(value).padStart(width, '0')}\n`, { flag: 'wx' });
  fs.renameSync(tmp, file);
}

const opts = parseArgs(process.argv.slice(2));
const file = path.resolve(opts.file);
const lockPath = `${file}.lock`;

// The branch the counter commit would land on, or '' if git can't say (0000352).
function currentBranch() {
  try {
    return execFileSync('git', ['rev-parse', '--abbrev-ref', 'HEAD'], { cwd: path.dirname(file), stdio: 'pipe' })
      .toString().trim();
  } catch {
    return '';
  }
}

// Nothing commits directly on an initiative branch. The check runs before the
// reservation, so a refusal leaves no gap in the id sequence.
if (opts.commit && currentBranch().startsWith('initiative/')) {
  fail('--commit refuses on initiative/*. Run it on a feat/ branch so the counter commit rides in a coordinator PR');
}

if (isSymlink(file)) fail(`${file} is a symlink`);
if (isSymlink(lockPath)) fail(`${lockPath} is a symlink`);

// Runs under the lock. It throws instead of exiting, so the caller releases the lock first.
function reserve(base) {
  let width = 7;
  let next;
  if (fs.existsSync(file)) {
    const text = fs.readFileSync(file, 'utf8').trim();
    if (!/^\d+$/.test(text)) throw new Error(`${file} does not hold a number`);
    width = text.length;
    next = Number(text);
  } else if (opts.init) {
    next = highestId(path.dirname(path.dirname(file))) + 1;
  } else {
    throw new Error(`${file} does not exist. Run with --init to create it`);
  }
  if (base !== null) {
    // A base value that can't fit the local width would block or widen the counter.
    if (String(Number(base) + opts.qty).length > width) warn('the base counter is too large for the local counter');
    else next = Math.max(next, Number(base));
  }
  const after = next + opts.qty;
  if (String(after).length > width) throw new Error(`reserving ${opts.qty} ids overflows ${width} digits`);
  writeCounter(file, after, width);
  const ids = [];
  for (let n = next; n < after; n++) ids.push(String(n).padStart(width, '0'));
  return ids;
}

// Commits the counter file alone. The path after the double dash limits the
// commit to that file, whatever else is staged.
function commitCounter(reserved) {
  const dir = path.dirname(file);
  const subject = reserved.length === 1
    ? `chore(ids): reserve id ${reserved[0]}`
    : `chore(ids): reserve ids ${reserved[0]} to ${reserved[reserved.length - 1]}`;
  try {
    execFileSync('git', ['add', '--', file], { cwd: dir, stdio: 'pipe' });
    execFileSync('git', ['commit', '-m', subject, '--', file], { cwd: dir, stdio: 'pipe' });
  } catch {
    fail('the ids stay reserved, but git could not commit the counter file');
  }
}

if (opts.init) fs.mkdirSync(path.dirname(file), { recursive: true });
// The network read runs before the lock, so a slow origin never holds it.
const remote = baseCounter(file);
const sibling = siblingCounter(file);
const base = remote === null ? sibling : sibling === null ? remote : Number(sibling) > Number(remote) ? sibling : remote;
const lockFd = takeLock(lockPath);
let ids;
let failure;
try {
  ids = reserve(base);
} catch (err) {
  failure = err.message;
} finally {
  fs.closeSync(lockFd);
  fs.rmSync(lockPath, { force: true });
}
if (failure) fail(failure);
if (opts.commit) commitCounter(ids);
process.stdout.write(`${ids.join('\n')}\n`);
