#!/usr/bin/env node
// initiative-status.mjs - read-only status view of an initiative run (0000450 REQ-001).
//
// Usage, run from the repository root:
//
//   node ravintio-zero/scripts/initiative-status.mjs [--root <dir>]
//
// Arguments:
//   --root <dir>   The working tree that holds plan/. Defaults to the current directory.
//
// Output: every line starts with "I-C Run: status:". The lines are, in order:
//   - the driver state: "driver running" if plan/.initiative-runner.lock exists, else "driver stopped"
//   - the counts: "merged {m}, ready {r}, running {u}, pending {p} of {total}, stopped {s}".
//     The stopped count is the number of running steps with a live stop (0000840). It is a part
//     of the running count, so older readers of the line keep working.
//   - one "ready step {n} PR #{k}" line for each ready step
//   - one "running step {n}" line for each running step with no live stop
//   - one "stopped step {n}" line for each running step with a live stop
//   - one "ended step {n}: the session wrote its result and has not exited" line for each running
//     step whose log plan/.initiative-logs/step-{n}.log ends on a result event (0000878). The
//     script reads the last 64 KB of the log as data. A symlinked log stops the script.
//   - one "stop step {n}: {text}" line for each live stop, cut to 200 characters,
//     or "no live stops"
//   - one "warning: uncommitted backlog entry plan/backlog/{folder}" line for each folder
//     under plan/backlog/ that git tracks no file in (0000739). If the id of the folder is at
//     or below .next-id on the initiative branch, the line adds the branch, the counter, and
//     any other folder there with that id. If git fails, one "warning: could not list
//     uncommitted backlog entries" line prints instead.
//
// Sources: the chart Status column in plan/current-initiative/initiative.md decides which steps
// have merged. A merged step never shows as ready, running, or stopped. The files
// plan/.initiative-control/step-{n}/ready (holding the PR number) and .../running decide the rest.
// Step numbers must match ^[1-9][0-9]{0,2}$.
//
// Live stops: an open "Blocked:" or "Question:" line in the worktree build log
// plan/.initiative-worktrees/step-{n}/plan/current/build-log.md, or in plan/current/build-log.md
// for the step at the chart position. A line may start with a list marker such as "- ". A later
// "Resolved:" line clears the earlier ones. The driver stop record
// plan/.initiative-logs/step-{n}.stop.json also counts, through step-stops.mjs. Its line prints
// as a stop. A record whose "resolved" count is below the count of Resolved: lines in the build
// log is cleared. The script ignores a malformed, foreign, or symlinked record without an error. A raw
// "I-D Advance: Blocked: queue stopped on step {n}" line in plan/.initiative-logs/step-{n}.log
// also counts. Log text is data. The script prints only the matched stop line.
//
// Safety: it writes no file and uses no network. The only commands it runs are the read-only
// git commands of backlog-uncommitted.mjs (ADR-0385). It refuses a symlink at any plan path it
// reads and stops with "I-C Run: Blocked: refused a symlinked plan path".
//
// Exit codes:
//   0  The view printed.
//   1  A bad argument, a missing initiative, or a refused symlink.
//
// It has no dependencies beyond Node, git, initiative-chart.mjs, backlog-uncommitted.mjs, and
// step-stops.mjs.
//
// Importing the file runs nothing. It exports collect, Stop, and the path readers, which
// console-read.mjs uses so the console status never forks from this view (0000641). The collect
// result also holds stopped, the set of running steps with a live stop, and ended, the set of
// running steps whose session wrote its result.

import { closeSync, existsSync, fstatSync, lstatSync, openSync, readFileSync, readSync, readdirSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { parseChart } from './initiative-chart.mjs';
import { uncommittedEntries } from './backlog-uncommitted.mjs';
import { RESOLVED_LINE, openStopRecord } from './step-stops.mjs';

const INITIATIVE = 'plan/current-initiative/initiative.md';
const LOCK = 'plan/.initiative-runner.lock';
const BUILD_LOG = 'plan/current/build-log.md';
const CONTROL = 'plan/.initiative-control';
const WORKTREES = 'plan/.initiative-worktrees';
const LOGS = 'plan/.initiative-logs';
const BACKLOG = 'plan/backlog';
const STEP_N = /^[1-9][0-9]{0,2}$/;
const MAX_STOP = 200;
const PREFIX = 'I-C Run: status:';

export class Stop extends Error {}

const cut = (text, max) => (text.length > max ? text.slice(0, max) : text);
const out = (line) => process.stdout.write(`${line}\n`);

function isLink(path) {
  try {
    return lstatSync(path).isSymbolicLink();
  } catch {
    return false;
  }
}

export function refuseLinks(root, rel) {
  let p = root;
  for (const part of rel.split('/')) {
    p = join(p, part);
    if (isLink(p)) throw new Stop('I-C Run: Blocked: refused a symlinked plan path');
  }
}

export function readText(root, rel) {
  refuseLinks(root, rel);
  const file = join(root, rel);
  return existsSync(file) ? readFileSync(file, 'utf8') : null;
}

export function listDir(root, rel) {
  refuseLinks(root, rel);
  const dir = join(root, rel);
  return existsSync(dir) ? readdirSync(dir) : [];
}

// The value of a front matter or list field such as "position: 3".
export function field(text, name) {
  const m = text.match(new RegExp(`^\\s*(?:[-*]\\s+)?\\**${name}\\**\\s*:\\s*\\**\\s*\`?([^\`\\n]*?)\`?\\s*$`, 'mi'));
  return m ? m[1].trim() : '';
}

const MARKER = /^[-*+]\s+/;
const CLOCK = /^\d\d:\d\d\s+/;
const OPEN = /^[A-Za-z0-9-]+(?: [A-Za-z]+)?:\s*(Blocked|Question):/;
const CLOSE = /^[A-Za-z0-9-]+(?: [A-Za-z]+)?:\s*Resolved:/;

// Open stop lines of a build log: those after the last Resolved line.
function openStops(text) {
  let open = [];
  for (const raw of text.split(/\r?\n/)) {
    const line = raw.trim().replace(MARKER, '').replace(CLOCK, '');
    if (CLOSE.test(line)) open = [];
    else if (OPEN.test(line)) open.push(line);
  }
  return open;
}

// The count of Resolved: lines that step-stops.mjs counts against a stop record.
const resolvedCount = (text) => text.split(/\r?\n/).filter((l) => RESOLVED_LINE.test(l)).length;

// The line of the stop record of a step, or null. A missing, malformed, symlinked, or foreign
// record gives null, and so does a record that a later Resolved: line has cleared (0000840).
// The reader only loads the record. It never calls observe, so it writes nothing.
function recordedStop(root, n, featureId, logText) {
  try {
    const record = openStopRecord(root, n, featureId);
    const line = record ? record.line() : null;
    if (line === null) return null;
    const file = readText(root, `${LOGS}/step-${n}.stop.json`);
    if (file === null || resolvedCount(logText ?? '') > Number(JSON.parse(file).resolved)) return null;
    return line;
  } catch {
    return null;
  }
}

// True when the last event of the step log is a result event (0000878). The script reads at most
// the last LOG_TAIL bytes. It treats the text as data, and it refuses a symlinked log.
const LOG_TAIL = 64 * 1024;
function endedSession(root, n) {
  const rel = `${LOGS}/step-${n}.log`;
  refuseLinks(root, rel);
  const file = join(root, rel);
  if (!existsSync(file)) return false;
  const fd = openSync(file, 'r');
  try {
    const size = fstatSync(fd).size;
    const len = Math.min(size, LOG_TAIL);
    const buf = Buffer.alloc(len);
    let got = 0;
    while (got < len) {
      const r = readSync(fd, buf, got, len - got, size - len + got);
      if (r === 0) break;
      got += r;
    }
    const last = buf.subarray(0, got).toString('utf8').split(/\r?\n/).filter((l) => l.trim() !== '').at(-1);
    if (last === undefined) return false;
    try {
      return JSON.parse(last)?.type === 'result';
    } catch {
      return false;
    }
  } finally {
    closeSync(fd);
  }
}

const QUEUE_STOP = /^(?:\d\d:\d\d )?(I-D Advance: Blocked: queue stopped on step ([1-9][0-9]{0,2})\b.*)$/;

export function collect(root) {
  const initiative = readText(root, INITIATIVE);
  if (initiative === null) throw new Stop('I-C Run: Blocked: no initiative at plan/current-initiative/initiative.md');
  let chart;
  try {
    chart = parseChart(initiative);
  } catch (e) {
    throw new Stop(`I-C Run: Blocked: bad initiative chart: ${cut(String(e.message), MAX_STOP)}`);
  }
  const merged = new Set(chart.steps.filter((s) => s.status === 'merged').map((s) => s.step));
  const ready = new Map();
  const running = new Set();
  for (const name of listDir(root, CONTROL)) {
    const m = name.match(/^step-(.+)$/);
    if (!m || !STEP_N.test(m[1])) continue;
    const n = Number(m[1]);
    if (merged.has(n)) continue;
    refuseLinks(root, `${CONTROL}/${name}`);
    const readyText = readText(root, `${CONTROL}/${name}/ready`);
    if (readyText !== null) ready.set(n, readyText.trim().replace(/^#/, '').replace(/[^0-9]/g, '') || '?');
    else if (readText(root, `${CONTROL}/${name}/running`) !== null) running.add(n);
  }
  const pending = chart.steps.filter((s) => !merged.has(s.step) && !ready.has(s.step) && !running.has(s.step)).length;

  const stops = new Map();
  const add = (n, line) => {
    if (merged.has(n)) return;
    if (!stops.has(n)) stops.set(n, []);
    // Control characters would let a log line move the cursor or colour the terminal.
    const text = cut(line.replace(/[\u0000-\u001f\u007f]+/g, ' ').trim(), MAX_STOP);
    if (!stops.get(n).includes(text)) stops.get(n).push(text);
  };
  const position = Number(field(initiative, 'position'));
  for (const st of chart.steps) {
    const n = st.step;
    const text = readText(root, `${WORKTREES}/step-${n}/plan/current/build-log.md`);
    if (text !== null) for (const l of openStops(text)) add(n, l);
    const mainText = n === position ? readText(root, BUILD_LOG) : null;
    if (mainText !== null) for (const l of openStops(mainText)) add(n, l);
    const recorded = recordedStop(root, n, st.featureId, text ?? mainText);
    if (recorded !== null) add(n, recorded);
  }
  for (const name of listDir(root, LOGS)) {
    if (!/^step-[1-9][0-9]{0,2}\.log$/.test(name)) continue;
    const text = readText(root, `${LOGS}/${name}`);
    if (text === null) continue;
    for (const raw of text.split('\n')) {
      const m = raw.trim().match(QUEUE_STOP);
      if (m) add(Number(m[2]), m[1]);
    }
  }
  // A running step with an open stop is stopped, not running.
  const stopped = new Set([...running].filter((n) => stops.has(n)));
  const ended = new Set([...running].filter((n) => endedSession(root, n)));
  return { chart, merged, ready, running, stopped, ended, pending, stops };
}

function main(argv) {
  let root = process.cwd();
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === '--root' && i + 1 < argv.length) root = resolve(argv[++i]);
    else throw new Stop(`I-C Run: Blocked: bad argument: ${cut(argv[i], 80)}`);
  }
  const s = collect(root);
  refuseLinks(root, LOCK);
  refuseLinks(root, BACKLOG);
  out(`${PREFIX} driver ${existsSync(join(root, LOCK)) ? 'running' : 'stopped'}`);
  out(`${PREFIX} merged ${s.merged.size}, ready ${s.ready.size}, running ${s.running.size}, pending ${s.pending} of ${s.chart.steps.length}, stopped ${s.stopped.size}`);
  for (const n of [...s.ready.keys()].sort((a, b) => a - b)) out(`${PREFIX} ready step ${n} PR #${s.ready.get(n)}`);
  for (const n of [...s.running].sort((a, b) => a - b)) out(`${PREFIX} ${s.stopped.has(n) ? 'stopped' : 'running'} step ${n}`);
  for (const n of [...s.ended].sort((a, b) => a - b)) out(`${PREFIX} ended step ${n}: the session wrote its result and has not exited`);
  const nums = [...s.stops.keys()].sort((a, b) => a - b);
  if (nums.length === 0) out(`${PREFIX} no live stops`);
  for (const n of nums) for (const t of s.stops.get(n)) out(`${PREFIX} stop step ${n}: ${t}`);
  warnUncommitted(root);
}

function warnUncommitted(root) {
  const entries = uncommittedEntries(root, readText(root, INITIATIVE));
  if (entries === null) return out(`${PREFIX} warning: could not list uncommitted backlog entries`);
  for (const { name, clash } of entries) {
    let line = `${PREFIX} warning: uncommitted backlog entry ${BACKLOG}/${name}`;
    if (clash) {
      line += `: id ${clash.id} is at or below ${clash.branch} .next-id ${clash.counter}`;
      if (clash.others.length > 0) line += `; ${clash.branch} holds ${clash.others.map((o) => `${BACKLOG}/${o}`).join(', ')}`;
    }
    out(line);
  }
}

// Importing the file runs nothing. The console imports collect (0000641).
if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  try {
    main(process.argv.slice(2));
  } catch (e) {
    if (e instanceof Stop) {
      out(e.message);
      process.exit(1);
    }
    throw e;
  }
}
