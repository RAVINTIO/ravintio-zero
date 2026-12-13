#!/usr/bin/env node
// pipeline-wait.mjs: waits for the pipeline run of a branch head and prints one verdict (0000748).
//
// Usage: node pipeline-wait.mjs [--branch name] [--sha commit]
//   --branch  the branch whose runs it reads. Default is the current branch.
//   --sha     the full 40 character commit to judge. Default is the commit of HEAD.
//   It polls `gh run list` and judges the newest run of each workflow for the commit. If the repo holds
//   .github/workflows/ravintio.yml, the workflow that the file names must be one of them. A full list
//   of 100 runs whose oldest run is of the commit never passes, because it may omit some.
//   While a run is open, each poll also reads `mergeable` of the branch's open PR with `gh pr view`.
//   A PR that reads CONFLICTING ends the wait, because GitHub runs no checks on a conflicting PR.
//   A failed read, a branch with no PR, and any other value leave the wait as it is.
//   The last line starts `pipeline-wait: passed`, `pipeline-wait: failed`, `pipeline-wait: timed out`,
//   or `pipeline-wait: conflict`.
//
// Env: PIPELINE_WAIT_SECONDS (default 3600) sets the limit. PIPELINE_WAIT_POLL (seconds, default 15)
//   sets the interval, with a floor of 1 second (0000883). GH_BIN overrides the gh binary.
//   The workflow file must be a regular file of less than 64 KB. A link or a larger file fails.
//
// Exit codes: 0 every judged run finished as success, skipped, or neutral. 1 a run failed, the limit
//   passed, or the workflow file gives no name. 2 bad usage, git cannot read the repo, or the PR
//   conflicts with its base.
//
// Every git and gh call takes an argument array. The script treats run names as data. It retries a
// failed or unreadable gh read until the limit.

import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { setTimeout as sleep } from 'node:timers/promises';

const GH = process.env.GH_BIN || 'gh';
const WORKFLOW_FILE = '.github/workflows/ravintio.yml';
const PASSING = new Set(['success', 'skipped', 'neutral']);
const RUN_FIELDS = 'databaseId,workflowName,headSha,status,conclusion';
const RUN_LIMIT = 100;
const MAX_WORKFLOW_BYTES = 64 * 1024;
const MIN_POLL_MS = 1000;

function finish(code, line) {
  console.log(`pipeline-wait: ${line}`);
  process.exit(code);
}

const usage = (reason) => finish(2, `usage error: ${reason}`);

const printable = (name) => name.replace(/[^A-Za-z0-9 ._-]/g, '').slice(0, 80);

// A positive number of seconds from the environment, in milliseconds.
function envMillis(name, fallbackSeconds) {
  const seconds = Number(process.env[name]);
  return 1000 * (Number.isFinite(seconds) && seconds > 0 ? seconds : fallbackSeconds);
}

function parseArgs(args) {
  const options = {};
  for (let i = 0; i < args.length; i += 2) {
    const flag = args[i];
    const value = args[i + 1];
    if (flag !== '--branch' && flag !== '--sha') usage('unknown argument');
    if (!value || value.startsWith('-')) usage(`${flag} needs a value`);
    options[flag.slice(2)] = value;
  }
  if (options.sha !== undefined && !/^[0-9a-f]{40}$/i.test(options.sha)) usage('--sha needs 40 hex characters');
  return options;
}

function git(args, reason) {
  const result = spawnSync('git', args, { encoding: 'utf8' });
  const text = result.status === 0 ? result.stdout.trim() : '';
  if (!text) usage(reason);
  return text;
}

// The top-level `name:` value of the pipeline workflow, or null when the repo has no such file.
function requiredWorkflow(root) {
  let text;
  try {
    const file = path.join(root, WORKFLOW_FILE);
    // A link or a pipe could feed the read from outside the repo, or without end.
    const stat = fs.lstatSync(file);
    if (!stat.isFile() || stat.size >= MAX_WORKFLOW_BYTES) {
      finish(1, `failed: ${WORKFLOW_FILE} is not a regular file of less than 64 KB`);
    }
    text = fs.readFileSync(file, 'utf8');
  } catch (error) {
    if (error.code === 'ENOENT') return null;
    finish(1, `failed: cannot read ${WORKFLOW_FILE}`);
  }
  const match = text.match(/^name:[ \t]*(?:"([^"\r\n]*)"|'([^'\r\n]*)'|([^\r\n]*?))[ \t]*(?:[ \t]#.*)?\r?$/m);
  const name = match && (match[1] ?? match[2] ?? match[3]);
  if (!name) finish(1, `failed: no top-level name in ${WORKFLOW_FILE}`);
  return name;
}

const isRun = (run) => typeof run === 'object' && run !== null && Number.isFinite(run.databaseId)
  && typeof run.workflowName === 'string' && typeof run.headSha === 'string' && typeof run.status === 'string';

// The run list of the branch, or null when the read cannot be trusted.
function readRuns(branch, timeout) {
  const result = spawnSync(GH, ['run', 'list', '--branch', branch, '--limit', String(RUN_LIMIT), '--json', RUN_FIELDS],
    { encoding: 'utf8', timeout, killSignal: 'SIGKILL', maxBuffer: 16 * 1024 * 1024 });
  if (result.error || result.status !== 0) return null;
  try {
    const runs = JSON.parse(result.stdout);
    return Array.isArray(runs) && runs.every(isRun) ? runs : null;
  } catch {
    return null;
  }
}

// The number of the open PR of the branch when it reads CONFLICTING, else null. Any failed read gives null.
function conflictingPr(branch, timeout) {
  const result = spawnSync(GH, ['pr', 'view', branch, '--json', 'number,mergeable'],
    { encoding: 'utf8', timeout, killSignal: 'SIGKILL', maxBuffer: 1024 * 1024 });
  if (result.error || result.status !== 0) return null;
  try {
    const pr = JSON.parse(result.stdout);
    return pr?.mergeable === 'CONFLICTING' && Number.isSafeInteger(pr.number) ? pr.number : null;
  } catch {
    return null;
  }
}

// gh leaves the name empty for a workflow it cannot look up, so each unnamed run counts on its own.
function newestPerWorkflow(runs, sha) {
  const newest = new Map();
  for (const run of runs.filter((each) => each.headSha === sha)) {
    const workflow = run.workflowName || run.databaseId;
    const seen = newest.get(workflow);
    if (!seen || run.databaseId > seen.databaseId) newest.set(workflow, run);
  }
  return newest;
}

// A full list may omit older runs of the commit when its oldest run is of the commit.
function mayOmitRuns(runs, sha) {
  if (runs.length < RUN_LIMIT) return false;
  return runs.reduce((a, b) => (b.databaseId < a.databaseId ? b : a)).headSha === sha;
}

const verdict = (state, reason) => ({ state, reason });
const aboutRun = (state, run, what) => verdict(state, `workflow ${printable(run.workflowName)} ${what}`);

// Judges the newest run of each workflow for the commit. A failure outranks every reason to wait.
function judge(runs, sha, required) {
  if (runs === null) return verdict('waiting', 'cannot read the runs');
  const newest = newestPerWorkflow(runs, sha);
  const judged = [...newest.values()];
  const failed = judged.find((run) => run.status === 'completed' && !PASSING.has(run.conclusion));
  if (failed) return aboutRun('failed', failed, 'did not succeed');
  if (required !== null && !newest.has(required)) {
    return verdict('waiting', `no run of workflow ${printable(required)} for the commit`);
  }
  if (judged.length === 0) return verdict('waiting', 'no run for the commit');
  const open = judged.find((run) => run.status !== 'completed');
  if (open) return aboutRun('waiting', open, 'has not finished');
  if (mayOmitRuns(runs, sha)) return verdict('waiting', 'the run list may omit runs of the commit');
  return verdict('passed', `${judged.length} workflow run(s) finished`);
}

const options = parseArgs(process.argv.slice(2));
const root = git(['rev-parse', '--show-toplevel'], 'git finds no repo here');
const branch = options.branch ?? git(['branch', '--show-current'], 'no current branch, pass --branch');
const sha = options.sha?.toLowerCase() ?? git(['rev-parse', '--verify', 'HEAD^{commit}'], 'git cannot read HEAD, pass --sha');
const required = requiredWorkflow(root);

const poll = Math.max(MIN_POLL_MS, envMillis('PIPELINE_WAIT_POLL', 15));
const deadline = Date.now() + envMillis('PIPELINE_WAIT_SECONDS', 3600);

for (;;) {
  // One gh call gets at most a minute, and at least five seconds near the limit.
  const timeout = Math.ceil(Math.max(5000, Math.min(60000, deadline - Date.now())));
  const { state, reason } = judge(readRuns(branch, timeout), sha, required);
  if (state === 'passed') finish(0, `passed: ${reason}`);
  if (state === 'failed') finish(1, `failed: ${reason}`);
  const conflict = conflictingPr(branch, timeout);
  if (conflict !== null) finish(2, `conflict: PR #${conflict} conflicts with its base`);
  const left = deadline - Date.now();
  if (left <= 0) finish(1, `timed out: ${reason}`);
  await sleep(Math.min(poll, left));
}
