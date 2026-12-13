#!/usr/bin/env node
// backlog-slug-check.mjs - refuses a slug that an open backlog entry already holds (0000883).
//
// Usage: node backlog-slug-check.mjs --target dir --slug slug
//
// An open entry is a folder named {7-digit id}-{slug} under plan/backlog/. The script reads
// that folder of the target, of every other worktree of the target repo, and of the tip of
// the initiative branch on origin when the chart of the target names an active initiative.
// It never writes a ref, a file, or FETCH_HEAD, and it never reads through a link.
//
// Exit codes:
//   0  No folder holds the slug. The script prints "backlog-slug-check: ok".
//   1  A folder holds the slug. The script prints one line that names it and where it is.
//   2  Bad usage.
//
// If origin can't be read, the script warns on stderr and checks the other places.

import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { GIT_GUARDS, GIT_REPO_VARS, activeChartBranch } from './initiative-branch.mjs';

const SLUG = /^[a-z0-9]+(-[a-z0-9]+)*$/;
const MAX_SLUG = 100;
const BACKLOG = path.join('plan', 'backlog');
const CHART = path.join('plan', 'current-initiative', 'initiative.md');
const MAX_CHART_BYTES = 1024 * 1024;
const GIT_TIMEOUT_MS = 30000;

function usage(message) {
  process.stderr.write(`backlog-slug-check: ${message}\n`);
  process.exit(2);
}

function parseArgs(argv) {
  const opts = { target: null, slug: null };
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if ((arg === '--target' || arg === '--slug') && i + 1 < argv.length) opts[arg.slice(2)] = argv[++i];
    else usage('usage: --target dir --slug slug');
  }
  if (opts.target === null || opts.slug === null) usage('usage: --target dir --slug slug');
  if (opts.slug.length > MAX_SLUG || !SLUG.test(opts.slug)) usage('the slug must be kebab-case');
  return opts;
}

function git(dir, args) {
  const env = { ...process.env, GIT_TERMINAL_PROMPT: '0', GIT_NO_LAZY_FETCH: '1' };
  for (const name of GIT_REPO_VARS) delete env[name];
  return execFileSync('git', [...GIT_GUARDS, ...args], { cwd: dir, stdio: 'pipe', timeout: GIT_TIMEOUT_MS, env }).toString();
}

function warn(message) {
  process.stderr.write(`backlog-slug-check: warning: ${message}\n`);
}

// The names under plan/backlog/ of a tree that end in the slug. A link is never followed.
function holdersIn(tree, slug) {
  const dir = path.join(tree, BACKLOG);
  try {
    if (fs.lstatSync(path.join(tree, 'plan')).isSymbolicLink() || fs.lstatSync(dir).isSymbolicLink()) return [];
    return fs.readdirSync(dir).filter((name) => holds(name, slug));
  } catch {
    return [];
  }
}

const holds = (name, slug) => /^\d{7}-/.test(name) && name.slice(8) === slug;

// A name is data. Control characters could move the cursor or add an output line.
const plain = (text) => text.replace(/[\u0000-\u001f\u007f-\u009f\u2028\u2029]|\p{Cf}/gu, ' ');

function report(name, where) {
  process.stdout.write(`backlog-slug-check: ${plain(name)} is open in ${plain(where)}\n`);
  process.exit(1);
}

const opts = parseArgs(process.argv.slice(2));
let target;
try {
  target = fs.realpathSync(opts.target);
  if (!fs.statSync(target).isDirectory()) throw new Error('not a directory');
} catch {
  usage(`${opts.target} is not a directory`);
}

for (const name of holdersIn(target, opts.slug)) report(name, 'the target');

let root = null;
try {
  root = fs.realpathSync(git(target, ['rev-parse', '--show-toplevel']).trim());
} catch {
  // A target that is not a repo has no other worktree and no branch.
}
if (root !== null && root === target) {
  let listing = '';
  try {
    listing = git(root, ['worktree', 'list', '--porcelain']);
  } catch {
    warn('could not list the worktrees');
  }
  for (const line of listing.split('\n')) {
    if (!line.startsWith('worktree ')) continue;
    let tree;
    try {
      tree = fs.realpathSync(line.slice('worktree '.length).replace(/\r$/, ''));
    } catch {
      continue;
    }
    if (tree === root) continue;
    for (const name of holdersIn(tree, opts.slug)) report(name, `the worktree ${tree}`);
  }

  let branch = null;
  try {
    const chart = path.join(root, CHART);
    const stat = fs.lstatSync(chart);
    if (stat.isFile() && stat.size <= MAX_CHART_BYTES) branch = activeChartBranch(fs.readFileSync(chart, 'utf8'));
  } catch {
    // No chart means no initiative.
  }
  if (branch !== null) {
    try {
      const ref = `refs/heads/${branch}`;
      const tip = /^([0-9a-f]{40,64})\t/.exec(git(root, ['ls-remote', '--exit-code', 'origin', ref]));
      if (!tip) throw new Error('no tip');
      git(root, ['fetch', '--quiet', '--no-tags', '--no-write-fetch-head', '--no-recurse-submodules', '--refmap=', 'origin', ref]);
      const names = git(root, ['ls-tree', '--name-only', '-z', tip[1], '--', `${BACKLOG.split(path.sep).join('/')}/`]).split('\0');
      for (const full of names) {
        const name = full.slice(full.lastIndexOf('/') + 1);
        if (holds(name, opts.slug)) report(name, `the branch ${branch} on origin`);
      }
    } catch {
      warn(`could not read ${branch} on origin`);
    }
  }
}
process.stdout.write('backlog-slug-check: ok\n');
