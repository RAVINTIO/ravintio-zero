#!/usr/bin/env node
// Runs a command in a clean clone of HEAD (0000385 REQ-003, ADR-002).
//
// Usage: node clean-clone-test.mjs [--workflow path] [--repo path] -- <command> [args...]
//   --workflow  the CI workflow file. Default .github/workflows/ravintio.yml.
//   --repo      the repository to clone. Default: the top of the current git tree.
//   The command runs with the clone as its working folder. With no command the
//   script runs: bash ravintio-zero/tests/run-tests.sh, with RAVINTIO_TEST_QUIET=1.
//
// The script clones the repository, checks out the commit HEAD names, runs the
// command, removes the clone on every exit, and exits with the command's code.
// If the local OS is not among the "runs-on" values of the workflow file, it
// prints "OS gap: local {os}, CI {list}" first. Committed files only: untracked
// and ignored files do not reach the clone. On a setup failure it prints one
// line to stderr and exits 2.
//
// suite-reuse.mjs reads two more lines (0000747 REQ-003, ADR-0386). Before the
// command, stdout gets "clean-clone-test: head {sha} command {JSON array}".
// After the command ends, stderr gets "clean-clone-test: exit {code}", or
// "clean-clone-test: exit signal {name}" if a signal ends the command.
//
// Suite slots (0000840 REQ-009, ADR-0396). If RAVINTIO_INITIATIVE_ROOT names the main root,
// the script takes a slot before it runs the command. A slot is the lock file
// $RAVINTIO_INITIATIVE_ROOT/plan/.initiative-logs/suite-slots/slot-{pid}, created with the
// flag wx and holding the process id. RAVINTIO_SUITE_SLOTS sets the count (a positive
// integer, default 2). When live holders reach the count, the script prints
// "clean-clone-test: waiting for a suite slot" once, polls every second, and prints
// "clean-clone-test: waited {seconds}s for a suite slot" when it starts. A holder that
// no longer runs counts as free and the script removes its file. The script frees its
// slot on every exit, including a failing command and a signal. With no initiative root
// it takes no slot. It refuses a suite-slots folder that is a symbolic link. Tests set
// RAVINTIO_SUITE_SLOT_POLL_MS to poll faster. The head line prints before the wait, so it
// stays the first line that suite-reuse.mjs reads, and the exit line stays last on stderr.

import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawn, execFileSync } from 'node:child_process';

function fail(message) {
  process.stderr.write(`clean-clone-test: ${message}\n`);
  process.exit(2);
}

function localFamily() {
  return { darwin: 'macos', linux: 'ubuntu', win32: 'windows' }[process.platform] || process.platform;
}

export function ciFamilies(workflowText) {
  const found = new Set();
  for (const m of workflowText.matchAll(/^\s*runs-on:\s*['"]?([A-Za-z]+)[-\w.]*/gm)) {
    found.add(m[1].toLowerCase());
  }
  return [...found];
}

function parseArgs(argv) {
  const opts = { workflow: path.join('.github', 'workflows', 'ravintio.yml'), repo: null, command: [] };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--') { opts.command = argv.slice(i + 1); break; }
    if (argv[i] === '--workflow' || argv[i] === '--repo') {
      if (i + 1 >= argv.length) fail(`${argv[i]} needs a path`);
      opts[argv[i].slice(2)] = argv[++i];
    } else fail(`unknown argument ${argv[i]}`);
  }
  return opts;
}

const git = (args, cwd) => execFileSync('git', args, { cwd, encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'] }).trim();

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

function alive(pid) {
  try { process.kill(pid, 0); return true; } catch (err) { return err.code === 'EPERM'; }
}

// Counts live holders and removes the files of dead ones.
function liveHolders(dir) {
  let live = 0;
  for (const name of fs.readdirSync(dir)) {
    const m = /^slot-(\d+)$/.exec(name);
    if (!m) continue;
    if (alive(Number(m[1]))) live++;
    else { try { fs.unlinkSync(path.join(dir, name)); } catch { /* another run removed it */ } }
  }
  return live;
}

function slotCount() {
  const raw = process.env.RAVINTIO_SUITE_SLOTS;
  if (raw === undefined || raw === '') return 2;
  if (!/^[1-9][0-9]*$/.test(raw)) fail(`RAVINTIO_SUITE_SLOTS must be a positive integer, got: ${raw}`);
  return Number(raw);
}

// Takes a slot and returns a function that frees it, or null when no initiative root exists.
async function takeSlot() {
  const root = process.env.RAVINTIO_INITIATIVE_ROOT;
  if (!root) return null;
  const count = slotCount();
  const dir = path.join(root, 'plan', '.initiative-logs', 'suite-slots');
  fs.mkdirSync(path.dirname(dir), { recursive: true });
  try { fs.mkdirSync(dir); } catch (err) { if (err.code !== 'EEXIST') throw err; }
  if (!fs.lstatSync(dir).isDirectory()) fail(`${dir} is not a folder, so no suite slot can be taken`);
  const file = path.join(dir, `slot-${process.pid}`);
  const poll = Number(process.env.RAVINTIO_SUITE_SLOT_POLL_MS) || 1000;
  const free = () => { try { fs.unlinkSync(file); } catch { /* already gone */ } };
  slotFree = free;
  const began = Date.now();
  let waited = false;
  for (;;) {
    if (liveHolders(dir) < count) {
      try { fs.writeFileSync(file, `${process.pid}\n`, { flag: 'wx' }); } catch (err) {
        if (err.code !== 'EEXIST') throw err;
        fs.writeFileSync(file, `${process.pid}\n`);
      }
      if (liveHolders(dir) <= count) break;
      free();
      await sleep(Math.floor(Math.random() * poll) + 1);
      continue;
    }
    if (!waited) { process.stderr.write('clean-clone-test: waiting for a suite slot\n'); waited = true; }
    await sleep(poll);
  }
  if (waited) process.stderr.write(`clean-clone-test: waited ${Math.round((Date.now() - began) / 1000)}s for a suite slot\n`);
  return free;
}

let slotFree = () => {};

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  let top;
  try {
    top = opts.repo ? path.resolve(opts.repo) : git(['rev-parse', '--show-toplevel'], process.cwd());
  } catch (err) {
    return fail('not inside a git repository');
  }

  let workflowText = null;
  try { workflowText = fs.readFileSync(path.resolve(top, opts.workflow), 'utf8'); } catch { /* no workflow file */ }
  if (workflowText !== null) {
    const ci = ciFamilies(workflowText);
    const local = localFamily();
    if (ci.length && !ci.includes(local)) process.stdout.write(`OS gap: local ${local}, CI ${ci.join(', ')}\n`);
  }

  let sha;
  try { sha = git(['rev-parse', 'HEAD'], top); } catch (err) { return fail(`cannot read HEAD: ${String(err.stderr || err.message).trim()}`); }

  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'ravintio-clean-clone-'));
  const clone = path.join(tmp, 'clone');
  let code = 2;
  let child = null;
  const cleanup = () => { slotFree(); try { fs.rmSync(tmp, { recursive: true, force: true }); } catch { /* best effort */ } };
  for (const sig of ['SIGINT', 'SIGTERM']) process.on(sig, () => { if (child) child.kill('SIGTERM'); cleanup(); process.exit(130); });
  try {
    try {
      git(['clone', '--quiet', '--no-hardlinks', '--no-checkout', top, clone], process.cwd());
      git(['checkout', '--quiet', '--detach', sha], clone);
    } catch (err) {
      process.stderr.write(`clean-clone-test: clone failed: ${String(err.stderr || err.message).trim()}\n`);
      return 2;
    }
    const env = { ...process.env };
    let cmd = opts.command;
    if (!cmd.length) { cmd = ['bash', 'ravintio-zero/tests/run-tests.sh']; env.RAVINTIO_TEST_QUIET = '1'; }
    process.stdout.write(`clean-clone-test: head ${sha} command ${JSON.stringify(cmd)}\n`);
    await takeSlot();
    const res = await new Promise((resolve) => {
      child = spawn(cmd[0], cmd.slice(1), { cwd: clone, env, stdio: 'inherit' });
      child.on('error', () => resolve({ status: 1, signal: null }));
      child.on('close', (status, signal) => resolve({ status, signal }));
    });
    slotFree();
    code = res.status === null ? 1 : res.status;
    process.stderr.write(`clean-clone-test: exit ${res.status === null ? `signal ${res.signal}` : code}\n`);
  } finally {
    cleanup();
  }
  return code;
}

// Set the code and let Node end, so a piped exit line is not cut off.
main().then((code) => { process.exitCode = code; }, (err) => {
  slotFree();
  process.stderr.write(`clean-clone-test: ${err.message}\n`);
  process.exitCode = 2;
});
