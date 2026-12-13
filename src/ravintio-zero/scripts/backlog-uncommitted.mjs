// backlog-uncommitted.mjs - finds uncommitted backlog entries (0000739 REQ-001, ADR-0385).
// Run directly, it renumbers the entries that clash (0000739 REQ-002).
//
// An uncommitted entry is a folder under plan/backlog/ that holds files and no tracked file.
// It clashes if its id is at or below plan/backlog/.next-id on the initiative branch. The
// counter and the folders on that branch come from the local refs, both origin and local.
//
// Usage: node backlog-uncommitted.mjs [--root dir] [--apply]
//   --root   the repository folder. Default is the current folder.
//   --apply  renumber the clashing entries. Without it, the script prints the plan.
//
// The preview lists each file that --apply would rewrite, with its match count (0000883).
// Before --apply writes a file, it reads the file again. If the text changed since the plan,
// the run stops and names the file. A failed run names the old and new id of each folder.
//
// With --apply, each clashing folder gets a fresh id from reserve-id.mjs, above the counter
// on the initiative branch. The script then rewrites the old ids in the files of all
// uncommitted entries. If two clashing folders share one id, a reference to that id is
// ambiguous. The script leaves those references as they are and prints a warning. It skips
// binary files and files over 1 MB.
//
// Exit codes:
//   0  The plan printed, the renumber finished, or no entry clashes.
//   1  A bad argument, an unsafe or unknown state, or a failed step. The script prints one
//      "I-E Delivery: Blocked:" line. After a write, that line names the renamed folders.
//
// Safety: the detection and the plan run read-only git commands, with no network call and no
// write. --apply fetches the initiative branch from origin, which moves its origin ref. It
// writes the backlog counter, renames folders, and rewrites files in uncommitted entries.
// Git can't restore those files. It never stages, commits, or edits a tracked entry. It
// checks each target before it writes the counter or an entry, and refuses a symlink. Git
// runs only at a root that holds a .git entry. The detection never reads an entry file.
//
// Importing the file runs nothing. initiative-status.mjs imports it. The caller refuses
// symlinked plan paths before the call.

import {
  accessSync, chmodSync, constants, existsSync, lstatSync, readFileSync, readdirSync, realpathSync, renameSync,
  rmSync, writeFileSync,
} from 'node:fs';
import { dirname, join, resolve, sep } from 'node:path';
import { fileURLToPath } from 'node:url';
import { execFileSync } from 'node:child_process';
import {
  INITIATIVE_BRANCH, COUNTER_VALUE, GIT_GUARDS as BASE_GUARDS, GIT_REPO_VARS, UPLOAD_PACK, chartBranch,
} from './initiative-branch.mjs';

const BACKLOG = 'plan/backlog';
const ENTRY_ID = /^(\d{7})(?:-|$)/;
const MAX_NAME = 200;
const GIT_TIMEOUT_MS = 10000;
const MAX_GIT_OUTPUT = 64 * 1024 * 1024;
// A tracked folder can pose as a bare repository and bring its own git config. That config
// can also name a file system monitor, which git would run as a command.
const GUARDS = [...BASE_GUARDS, '-c', 'core.fsmonitor=false'];

const CHART = 'plan/current-initiative/initiative.md';
const COUNTER = `${BACKLOG}/.next-id`;
const RESERVE = join(dirname(fileURLToPath(import.meta.url)), 'reserve-id.mjs');
const RENAMABLE = /^\d{7}-[a-z0-9-]+$/;
const LOCAL_COUNTER = /^\d{7}$/;
const HIGHEST_ID = 9999999;
const MAX_RESERVE = 1000;
// A larger gap between the two counters points to a damaged counter.
const MAX_COUNTER_GAP = 100 * MAX_RESERVE;
const MAX_TEXT_BYTES = 1024 * 1024;
const FETCH_TIMEOUT_MS = 30000;
const RESERVE_TIMEOUT_MS = 120000;

function git(root, args, timeout = GIT_TIMEOUT_MS) {
  // No lock keeps the index as it is. No lazy fetch keeps a partial clone off the network.
  const env = { ...process.env, GIT_TERMINAL_PROMPT: '0', GIT_OPTIONAL_LOCKS: '0', GIT_NO_LAZY_FETCH: '1' };
  for (const name of GIT_REPO_VARS) delete env[name];
  return execFileSync('git', [...GUARDS, ...args], {
    cwd: root, stdio: 'pipe', timeout, maxBuffer: MAX_GIT_OUTPUT, env,
  }).toString();
}

const items = (text) => text.split('\0').filter(Boolean);

// A folder name is data. Control characters in it could move the cursor or add an output line.
// Format characters such as U+202E, and the line and paragraph separators, can also reorder or split a line (0000883).
const oneLine = (text) => text.replace(/[\u0000-\u001f\u007f-\u009f\u2028\u2029]|\p{Cf}/gu, ' ');
const printable = (name) => oneLine(name).slice(0, MAX_NAME);
const shown = (path) => path.split('/').map(printable).join('/');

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

// The initiative branch that the chart names, or null if the name is not valid.
const initiativeBranch = chartBranch;

// The higher counter of the initiative branch and its folders, or null if no claim is possible.
function baseState(root, chartText) {
  const branch = initiativeBranch(chartText);
  if (!branch) return null;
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

// --- The renumber mode --------------------------------------------------------------------

const say = (line) => process.stdout.write(`backlog-uncommitted: ${line}\n`);
const sayNoClash = () => say('no uncommitted entry clashes');

function parseArgs(argv) {
  const opts = { root: process.cwd(), apply: false };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--apply') opts.apply = true;
    else if (argv[i] === '--root' && i + 1 < argv.length) opts.root = resolve(argv[++i]);
    else throw new Error(`bad argument: ${printable(argv[i])}`);
  }
  return opts;
}

// The stat of a path, with no link followed, or null if nothing is there.
const statOf = (path) => lstatSync(path, { throwIfNoEntry: false }) ?? null;

const refusedLink = (rel) => new Error(`refused a symlink at ${shown(rel)}`);

function refuseLinkedPath(root, rel) {
  const parts = rel.split('/');
  for (let n = 1; n <= parts.length; n++) {
    const part = parts.slice(0, n).join('/');
    if (statOf(join(root, part))?.isSymbolicLink()) throw refusedLink(part);
  }
}

// The text of a plan file, or null if it is missing. A pipe or a huge file could stall the read.
function planText(root, rel) {
  refuseLinkedPath(root, rel);
  const stat = statOf(join(root, rel));
  if (!stat) return null;
  if (!stat.isFile() || stat.size > MAX_TEXT_BYTES) throw new Error(`${rel} is not a regular file of a normal size`);
  return readFileSync(join(root, rel), 'utf8');
}

// Every regular file under a folder. It refuses a symlink and a nested repository.
function filesUnder(root, rel) {
  return readdirSync(join(root, rel), { withFileTypes: true }).flatMap((item) => {
    const path = `${rel}/${item.name}`;
    if (item.isSymbolicLink()) throw refusedLink(path);
    if (item.name === '.git') throw new Error(`refused a nested repository at ${shown(path)}`);
    if (item.isDirectory()) return filesUnder(root, path);
    return item.isFile() ? [path] : [];
  });
}

// The files of the uncommitted entries. No path under plan/backlog/ that the run uses is a link.
function targetFiles(root, names) {
  for (const item of readdirSync(join(root, BACKLOG), { withFileTypes: true })) {
    if (item.isSymbolicLink()) throw refusedLink(`${BACKLOG}/${item.name}`);
  }
  return names.flatMap((name) => filesUnder(root, `${BACKLOG}/${name}`));
}

// Updates the origin ref of the initiative branch. The empty --refmap leaves every other ref.
function fetchBranch(root, branch) {
  try {
    // Without a URL, git reads a folder named origin as the remote. --upload-pack keeps a config command from running.
    if (git(root, ['config', '--get', 'remote.origin.url']).trim() === '') throw new Error('no url');
    git(root, [
      'fetch', '--quiet', '--no-tags', '--no-prune', '--no-write-fetch-head', '--no-recurse-submodules', '--refmap=',
      UPLOAD_PACK, 'origin', `+refs/heads/${branch}:refs/remotes/origin/${branch}`,
    ], FETCH_TIMEOUT_MS);
  } catch {
    say(`warning: could not fetch ${branch}. Using the local refs`);
  }
}

// The ids that two or more of these entries hold.
function sharedIds(entries) {
  const ids = entries.map((e) => e.clash.id);
  return [...new Set(ids.filter((id, i) => ids.indexOf(id) !== i))];
}

function warnShared(entries) {
  for (const id of sharedIds(entries)) {
    say(`warning: two or more clashing entries share id ${id}. References to ${id} stay as they are`);
  }
}

function printPlan(renames, unfit, rewrites) {
  for (const { name, clash } of renames) {
    say(`would renumber ${BACKLOG}/${name} (id ${clash.id} is at or below ${clash.branch} .next-id ${clash.counter})`);
  }
  warnShared(renames);
  for (const { rel, count } of rewrites) say(`would rewrite ${shown(rel)} (${count} ${count === 1 ? 'match' : 'matches'})`);
  if (renames.length > 0) return;
  for (const { name } of unfit) say(`warning: --apply refuses the folder name ${BACKLOG}/${printable(name)}`);
}

// A pattern for the old ids that one folder alone gives up, or null if there is none.
function oldIdPattern(renames) {
  const shared = sharedIds(renames);
  const ids = renames.map((e) => e.clash.id).filter((id) => !shared.includes(id));
  // A longer run of digits is another number.
  return ids.length > 0 ? new RegExp(`(?<!\\d)(?:${ids.join('|')})(?!\\d)`, 'g') : null;
}

// The text of a file that names an old id, or null. latin1 keeps every byte as it is.
function textToRewrite(path, pattern) {
  if (lstatSync(path).size > MAX_TEXT_BYTES) return null;
  const text = readFileSync(path, 'latin1');
  return !text.includes('\0') && text.search(pattern) >= 0 ? text : null;
}

// The files to rewrite, as { rel, text }. It reads and checks each of them before any write.
function plannedRewrites(root, files, pattern) {
  if (!pattern) return [];
  return files.flatMap((rel) => {
    const text = textToRewrite(join(root, rel), pattern);
    if (text === null) return [];
    accessSync(dirname(join(root, rel)), constants.W_OK);
    return [{ rel, text }];
  });
}

// The files that the plan would rewrite, as { rel, count }. The preview only reads.
function previewRewrites(root, names, pattern) {
  if (!pattern) return [];
  try {
    return targetFiles(root, names).flatMap((rel) => {
      const text = textToRewrite(join(root, rel), pattern);
      return text === null ? [] : [{ rel, count: text.match(pattern).length }];
    });
  } catch (e) {
    say(`warning: could not list the files to rewrite: ${printable(String(e.message))}`);
    return [];
  }
}

// What the counter and the folders allow for the fresh ids. It throws before any write.
function idRange(root, base, count) {
  const text = planText(root, COUNTER)?.trim();
  if (!text || !LOCAL_COUNTER.test(text)) throw new Error(`${COUNTER} does not hold a seven digit number`);
  const local = Number(text);
  const floor = Number(base.counter);
  const taken = new Set([...readdirSync(join(root, BACKLOG)), ...base.names].map(idOf).filter(Boolean).map(Number));
  if (floor - local >= MAX_COUNTER_GAP) throw new Error(`${COUNTER} is too far below the counter on ${base.branch}`);
  if (Math.max(local, floor + 1) + taken.size + count > HIGHEST_ID) throw new Error('no seven digit ids are left');
  accessSync(join(root, BACKLOG), constants.W_OK);
  return { local, floor, taken };
}

function reserveBlock(root, qty) {
  try {
    return execFileSync(process.execPath, [RESERVE, String(qty), '--file', join(root, COUNTER)], {
      cwd: root, stdio: 'pipe', timeout: RESERVE_TIMEOUT_MS,
    }).toString().split('\n').filter(Boolean);
  } catch (e) {
    const reason = String(e.stderr || e.message).trim().split('\n').pop();
    throw new Error(`could not reserve ids: ${reason}`);
  }
}

// Fresh ids above the floor that no folder holds. The counter can start far below the floor.
function freshIds(root, count, { local, floor, taken }) {
  const fresh = [];
  let next = local;
  while (fresh.length < count) {
    const qty = Math.min(MAX_RESERVE, Math.max(floor + 1 - next, 0) + count - fresh.length);
    const block = reserveBlock(root, qty);
    next = Number(block.at(-1)) + 1;
    fresh.push(...block.filter((id) => Number(id) > floor && !taken.has(Number(id))).slice(0, count - fresh.length));
  }
  return fresh;
}

// A temporary file and a rename leave the old content whole if the write fails.
function replaceFile(path, text) {
  const tmp = `${path}.tmp-${process.pid}`;
  const { mode } = lstatSync(path);
  try {
    writeFileSync(tmp, text, { encoding: 'latin1', flag: 'wx', mode: 0o600 });
    chmodSync(tmp, mode & 0o777);
    renameSync(tmp, path);
  } catch (e) {
    if (e.code !== 'EEXIST') rmSync(tmp, { force: true });
    throw e;
  }
}

// Renames the folders, then rewrites the files. A failure names what changed and what did not.
function renumber(root, renames, rewrites, pattern, range) {
  const renamed = [];
  const idPairs = [];
  const pending = new Set(rewrites.map((r) => r.rel));
  try {
    const fresh = freshIds(root, renames.length, range);
    const moves = renames.map(({ name, clash }, i) => ({ name, id: clash.id, fresh: fresh[i], to: `${fresh[i]}${name.slice(7)}` }));
    // A rename would replace an empty folder, so each destination must still be free.
    for (const { to } of moves) {
      if (statOf(join(root, BACKLOG, to))) throw new Error(`${BACKLOG}/${to} already exists`);
    }
    for (const { name, to } of moves) {
      renameSync(join(root, BACKLOG, name), join(root, BACKLOG, to));
      renamed.push(`${BACKLOG}/${name} to ${BACKLOG}/${to}`);
      idPairs.push(`${moves.find((m) => m.name === name).id} to ${moves.find((m) => m.name === name).fresh}`);
      say(`renumbered ${renamed.at(-1)}`);
    }
    const newId = new Map(moves.map((m) => [m.id, m.fresh]));
    const newName = new Map(moves.map((m) => [m.name, m.to]));
    for (const { rel, text } of rewrites) {
      const parts = rel.split('/');
      parts[2] = newName.get(parts[2]) ?? parts[2];
      const path = parts.join('/');
      // Another session can edit the file after the plan. A stale rewrite would erase that edit.
      if (readFileSync(join(root, path), 'latin1') !== text) throw new Error(`${shown(path)} changed since the plan`);
      replaceFile(join(root, path), text.replace(pattern, (id) => newId.get(id)));
      pending.delete(rel);
      say(`rewrote ${shown(path)}`);
    }
  } catch (e) {
    const left = [...pending].map(shown);
    throw new Error(`the run failed after its checks: ${e.message}. `
      + `Renamed folders: ${renamed.join(', ') || 'none'}. `
      + `Ids renumbered: ${idPairs.join(', ') || 'none'}. `
      + `Files not rewritten, by their old path: ${left.join(', ') || 'none'}. The counter can have moved`);
  }
}

// An error from node or from reserve-id.mjs can name absolute paths. This makes each path
// under the root relative. The longer form goes first, because it can contain the shorter one.
function fromRoot(root, text) {
  let real = root;
  try {
    real = realpathSync(root);
  } catch {
    // A root that does not resolve has one form only.
  }
  return [real, root].sort((a, b) => b.length - a.length)
    .reduce((out, form) => out.replaceAll(`${form}${sep}`, '').replaceAll(form, '.'), text);
}

function main(argv) {
  const opts = parseArgs(argv);
  try {
    runMode(opts);
  } catch (e) {
    throw new Error(fromRoot(opts.root, String(e.message)));
  }
}

// Prints the plan, or applies it.
function runMode({ root, apply }) {
  if (!existsSync(join(root, '.git'))) throw new Error('the root holds no .git entry');
  refuseLinkedPath(root, BACKLOG);
  const chartText = planText(root, CHART) ?? '';
  let names;
  try {
    names = untrackedFolders(root);
  } catch {
    throw new Error('git could not list the uncommitted backlog entries');
  }
  if (names.length === 0) return sayNoClash();
  // The link checks run before the fetch, which is the first thing that writes.
  const files = apply ? targetFiles(root, names) : [];
  const branch = initiativeBranch(chartText);
  if (apply && branch) fetchBranch(root, branch);
  const base = baseState(root, chartText);
  if (!base) throw new Error('no readable .next-id on the initiative branch that the chart names');
  const clashing = names.map((name) => ({ name, clash: clashOf(name, base) })).filter((e) => e.clash);
  if (clashing.length === 0) return sayNoClash();
  const renames = clashing.filter((e) => RENAMABLE.test(e.name));
  const unfit = clashing.filter((e) => !RENAMABLE.test(e.name));
  if (!apply) return printPlan(renames, unfit, renames.length > 0 ? previewRewrites(root, names, oldIdPattern(renames)) : []);
  if (unfit.length > 0) {
    const list = unfit.map((e) => `${BACKLOG}/${printable(e.name)}`).join(', ');
    throw new Error(`refused the folder name ${list}. A folder to renumber needs the form {id}-{slug}, with a lower case slug`);
  }
  const pattern = oldIdPattern(renames);
  const rewrites = plannedRewrites(root, files, pattern);
  const range = idRange(root, base, renames.length);
  warnShared(renames);
  renumber(root, renames, rewrites, pattern, range);
}

function runDirectly() {
  try {
    return realpathSync(process.argv[1]) === realpathSync(fileURLToPath(import.meta.url));
  } catch {
    return false;
  }
}

// Importing the file runs nothing.
if (runDirectly()) {
  try {
    main(process.argv.slice(2));
  } catch (e) {
    process.stdout.write(`I-E Delivery: Blocked: ${oneLine(String(e.message))}\n`);
    process.exitCode = 1;
  }
}
