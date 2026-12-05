// backlog-uncommitted.mjs - finds uncommitted backlog entries (0000739 REQ-001, ADR-0385).
//
// An uncommitted entry is a folder under plan/backlog/ that holds files and no tracked file.
// It clashes if its id is at or below plan/backlog/.next-id on the initiative branch. The
// counter and the folders on that branch come from the local refs, both origin and local.
//
// Safety: it runs read-only git commands, with no network call and no write. It runs git only
// at a root that holds a .git entry. It never reads the content of an entry file.
//
// Importing the file runs nothing. initiative-status.mjs imports it. The caller refuses
// symlinked plan paths before the call.

import { existsSync } from 'node:fs';
import { join } from 'node:path';
import { execFileSync } from 'node:child_process';

const BACKLOG = 'plan/backlog';
const INITIATIVE_BRANCH = /^initiative\/\d{7}-[a-z0-9-]{1,180}$/;
const COUNTER_VALUE = /^\d{1,15}$/;
const ENTRY_ID = /^(\d{7})(?:-|$)/;
const MAX_NAME = 200;
const GIT_TIMEOUT_MS = 10000;
const MAX_GIT_OUTPUT = 64 * 1024 * 1024;
// A tracked folder can pose as a bare repository and bring its own git config. That config
// can also name a file system monitor, which git would run as a command.
const GIT_GUARDS = ['-c', 'safe.bareRepository=explicit', '-c', 'protocol.ext.allow=never', '-c', 'core.fsmonitor=false'];
// An inherited value would point git away from the repo at the root.
const GIT_REPO_VARS = ['GIT_DIR', 'GIT_WORK_TREE', 'GIT_COMMON_DIR', 'GIT_INDEX_FILE'];

function git(root, args) {
  // No lock keeps the index as it is. No lazy fetch keeps a partial clone off the network.
  const env = { ...process.env, GIT_TERMINAL_PROMPT: '0', GIT_OPTIONAL_LOCKS: '0', GIT_NO_LAZY_FETCH: '1' };
  for (const name of GIT_REPO_VARS) delete env[name];
  return execFileSync('git', [...GIT_GUARDS, ...args], {
    cwd: root, stdio: 'pipe', timeout: GIT_TIMEOUT_MS, maxBuffer: MAX_GIT_OUTPUT, env,
  }).toString();
}

const items = (text) => text.split('\0').filter(Boolean);

// A folder name is data. Control characters in it could move the cursor or add an output line.
const printable = (name) => name.replace(/[\u0000-\u001f\u007f-\u009f]/g, ' ').slice(0, MAX_NAME);

// The names of the folders under plan/backlog/ that hold at least one of these files.
const folders = (paths) => new Set(paths.map((p) => p.split('/')).filter((p) => p.length > 3).map((p) => p[2]));

function untrackedFolders(root) {
  const tracked = folders(items(git(root, ['ls-files', '-z', '--cached', '--', BACKLOG])));
  const others = folders(items(git(root, ['ls-files', '-z', '--others', '--exclude-standard', '--', BACKLOG])));
  return [...others].filter((name) => !tracked.has(name)).sort();
}

// The counter and the backlog folders that one ref holds, or null if the ref can't give them.
function readRef(root, ref) {
  try {
    const tip = git(root, ['rev-parse', '--verify', '--quiet', `${ref}^{commit}`]).trim();
    const counter = git(root, ['cat-file', 'blob', `${tip}:${BACKLOG}/.next-id`]).trim();
    if (!COUNTER_VALUE.test(counter)) return null;
    const names = items(git(root, ['ls-tree', '-z', '-d', '--name-only', tip, '--', `${BACKLOG}/`]))
      .map((p) => p.slice(BACKLOG.length + 1));
    return { counter, names };
  } catch {
    return null;
  }
}

// The higher counter of the initiative branch and its folders, or null if no claim is possible.
function baseState(root, chartText) {
  const line = /^\*\*Branch:\*\*[ \t]*(.*?)[ \t\r]*$/m.exec(chartText);
  const branch = line ? line[1] : '';
  if (!INITIATIVE_BRANCH.test(branch)) return null;
  const found = [`refs/remotes/origin/${branch}`, `refs/heads/${branch}`]
    .map((ref) => readRef(root, ref))
    .filter(Boolean);
  if (found.length === 0) return null;
  const counter = found.reduce((a, b) => (Number(b.counter) > Number(a.counter) ? b : a)).counter;
  return { branch, counter, names: [...new Set(found.flatMap((f) => f.names))].sort() };
}

const idOf = (name) => ENTRY_ID.exec(name)?.[1];

// The clash of one folder with the base state as { id, branch, counter, others }, or null.
// The folder names stay raw.
function clashOf(name, base) {
  const id = idOf(name);
  if (!base || !id || Number(id) > Number(base.counter)) return null;
  const others = base.names.filter((other) => other !== name && idOf(other) === id);
  return { id, branch: base.branch, counter: base.counter, others };
}

// Each uncommitted entry under the root, as { name, clash }. The clash is null, or it holds
// { id, branch, counter, others }. Names are safe to print. A root with no .git entry gives
// an empty list. The result is null if git can't list the files.
export function uncommittedEntries(root, chartText) {
  if (!existsSync(join(root, '.git'))) return [];
  let names;
  try {
    names = untrackedFolders(root);
  } catch {
    return null;
  }
  if (names.length === 0) return [];
  const base = baseState(root, chartText);
  return names.map((name) => {
    const clash = clashOf(name, base);
    return { name: printable(name), clash: clash && { ...clash, others: clash.others.map(printable) } };
  });
}
