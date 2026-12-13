#!/usr/bin/env node
// initiative-watch.mjs - read-only progress watcher for an initiative run (0000205 REQ-003).
//
// Usage, run from the repository root:
//
//   node ravintio-zero/scripts/initiative-watch.mjs [--root <dir>] [--once]
//
// Arguments:
//   --root <dir>   The working tree that holds plan/. Defaults to the current directory.
//   --once         Run one pass, print the heartbeat, and exit 0.
//   --since-lines <n>
//                  Test aid, with --once. On the first sight of a build log, treat its first n
//                  lines as already seen, to simulate an earlier pass.
//   --since-commit <sha>
//                  Test aid, with --once. Treat commits up to and including sha as already
//                  seen, to simulate an earlier pass.
//   --since-bytes <n>
//                  Test aid, with --once. Treat the first n bytes of the step log as already
//                  seen. Without it the first pass starts at the end of the log.
//   --passes <n>   Test aid, with --once. Run n passes in one process, then exit 0.
//   --poll-ms <n>  Test aid. Wait n milliseconds between passes instead of POLL_MS. n is a
//                  positive integer of 1 to 6 digits.
//   --now <iso>    Test aid. Use this time as the clock instead of the system clock.
//   There is no --state flag. The script keeps its state in memory and writes no file.
//
// What it does:
//   Every POLL_MS it reads plan/current/build-log.md (or the newest archived build log of the
//   running step's own feature when the current one is gone) and `git log`. It prints one line per event, each starting with
//   "I-C Run: event:". The events are:
//     - a new "Complete:" line, such as "P1 Plan: Complete: ..."
//     - a new "Blocked:" line
//     - a new "Question:" line
//     - a new "Resolved:" line
//     - a new commit, with its subject only
//
//   New events (0000735, 0000878): the event text is a build log line without its bullet or heading marks.
//   A Complete or Resolved line counts under its phase prefix and status, so a new time or new wording
//   prints no second event. A Blocked or Question line counts under its text without a leading time.
//   The watcher counts how often it has seen each key. Each pass prints each copy above
//   that count, so a new line prints wherever the step writes it. A count never falls. A missing,
//   shorter, or restored log therefore repeats nothing. The serial path keeps one record for each
//   build log heading, so a log that moves to its archive keeps its record. Each concurrent step
//   keeps its own record. Lines present on the first sight of the first serial log, or of a
//   concurrent step, count as seen.
//
//   Activity: the driver starts each step with --output-format stream-json, so the step log
//   (plan/.initiative-logs/step-{position}.log) holds one JSON event per line. The watcher
//   reads new bytes of that log each pass and prints one "I-C Run: activity: ..." line per
//   tool call ("tool: {name} {detail}"), subagent start ("agent: started {type} {description}"),
//   and assistant text ("text: {first line}"), in the order received. Each line is cut to
//   200 characters in total. A partial last line waits for the next pass. A line that is
//   not valid JSON or has an unknown shape is skipped. Tool results are never printed.
//
//   Stale log: if a commit is at least STALE_MS newer than the build log and the build log has
//   not changed for STALE_MS, it prints "I-C Run: stale: ...". It prints each stale state once.
//   The state is the log modification time plus the newest commit, kept in memory only.
//
//   Branch change: commits are listed with `git log {last-seen}..HEAD` when the last-seen
//   commit is an ancestor of HEAD. If it is not, or git does not know it, the watcher prints
//   one "I-C Run: event: branch changed to {branch}" line and no commit lines.
//
//   Waiting: with no plan/current/build-log.md, it prints "I-C Run: waiting for the build log" once
//   per absence and skips the stale check, because a step has not written its log yet (0000354).
//   With no build log to read, a heartbeat reads "step {n}: no build log yet" and names no phase
//   (0000675). A concurrent step reads plan/.initiative-worktrees/step-{n}/plan/current/build-log.md.
//   With no such file, it reads the newest archived build log of its own feature in that worktree.
//   The chart gives the feature id (0000735).
//   The heartbeat and the activity lines name the running step from the newest
//   plan/.initiative-logs/step-{n}.log by modification time, not from the chart position.
//   Heartbeat: every HEARTBEAT_MS it prints "I-C Run: heartbeat: ..." with the step (the
//   position in plan/current-initiative/initiative.md), the phase (the last "### P<n>:"
//   heading), the last build log line cut to 200 characters, the time since the last change,
//   and whether plan/.initiative-runner.lock is held. With --once it always prints one.
//
//   Heartbeat parts (0000840): the quoted last line is the last line that starts with "- " above
//   the "## Summary" heading, or the last such line when no heading exists. With no such line it is
//   the last non-empty line. The change age counts from the later of the file time and the time in
//   that line, a trailing "(hh:mm)" or a leading "hh:mm". When a process runs under the step's
//   .t/ravintio-clean-clone-* folder, the heartbeat adds "suite running {name}, {age}" after the
//   change age. The name is the test-*.sh file in the command line, else "full suite". The age
//   counts from the creation of the clean-clone folder. The watcher reads the process list with
//   one `ps -axo pid=,command=` call through spawnSync with an argument array. RAVINTIO_WATCH_PS
//   names another executable for tests. The stale check prints nothing while a suite runs.
//   0000878: a process whose command line names run-tests.sh or a test-*.sh file also counts when
//   `lsof -a -d cwd -p {pid} -Fn` reports a folder in the step worktree. RAVINTIO_WATCH_LSOF names
//   another executable for tests. A clean-clone match wins. The age counts from the process start.
//
//   Stop events (0000840): the driver writes plan/.initiative-logs/step-{n}.stop.json, JSON with
//   featureId, line, and resolved. The watcher reads it as data. It prints one
//   "I-C Run: stop: step {n}: {line}" line for each new or changed line, and prints a line again
//   only when it changes. A record on the first pass counts as seen. A malformed, oversized, or
//   symlinked record prints nothing.
//
//   Concurrent run (0000379 REQ-006): when one or more plan/.initiative-control/step-{n}/running
//   files exist, the watcher reports every step with a running or ready file, in step order, and
//   no longer reads plan/current/build-log.md. Step numbers must match ^[1-9][0-9]{0,2}$. For each
//   step it reads the worktree build log plan/.initiative-worktrees/step-{n}/plan/current/build-log.md
//   and the stream log plan/.initiative-logs/step-{n}.log. It prints "I-C Run: event: step {n}: ..."
//   and "I-C Run: activity: step {n}: ..." lines, and per step a heartbeat
//   "I-C Run: heartbeat: step {n}, phase ..., last ..., last change ... ago". A step with a ready
//   file prints "I-C Run: heartbeat: step {n}, ready PR #{k}" instead. Commit events still print.
//   With no control folder the output is unchanged.
//
//   Chart state (0000450 REQ-002): each pass reads the chart, which is the initiative file, with
//   parseChart. A missing or malformed chart, or one with no "## Steps" table, yields no steps and
//   never stops the watcher. A step with chart Status "merged" is never listed as ready or running
//   and prints no ready heartbeat, whatever its control files hold.
//
//   Queue and driver events (0000450 REQ-002):
//     - "I-C Run: event: step {n} ready PR #{k}" prints once for a new ready file of a step the
//       chart does not mark merged. It prints "?" for k when the file is not a PR number. It works
//       with no running file. Ready files that exist on the first pass count as already seen.
//     - A raw line in a step log that starts, after an optional "hh:mm ", with
//       "I-D Advance: Blocked: queue stopped on step {n}" prints once as "I-C Run: event: " and
//       the line, cut to 200 characters. A merged step n prints nothing.
//     - "I-C Run: event: driver exited" prints once when the lock file was present on an earlier
//       pass and is gone while the initiative file remains.
//   Every heartbeat ends with ", merged {m} of {total}" when the chart has steps.
//
//   Delivery: when the lock file and the initiative file are both gone, it prints one
//   "I-E Delivery: ..." line and exits 0.
//
// Safety: it writes no file. It runs only `git log`, `git rev-parse`, `git merge-base
// --is-ancestor`, and `git branch --show-current`, through spawnSync with an argument array. It refuses a
// symlink at plan, at plan/current, at plan/_archive, or at any file it reads, and stops with
// "I-C Run: Blocked: refused a symlinked plan path". Every line is cut to 500 characters.
//
// Exit codes:
//   0  Delivery is complete, or --once finished.
//   1  A bad argument or a refused symlink.
//
// It has no dependencies beyond Node.

import { spawnSync } from 'node:child_process';
import { closeSync, existsSync, lstatSync, openSync, readFileSync, readSync, readdirSync, realpathSync, statSync, writeSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { parseChart } from './initiative-chart.mjs';

const POLL_MS = 10000;
const HEARTBEAT_MS = 300000;
const STALE_MS = 900000;
const MAX_LINE = 500;
const MAX_TAIL = 200;
const MAX_ACTIVITY = 200;
const LOGS = 'plan/.initiative-logs';
const MAX_CWD_CHECKS = 20;
const MAX_COMMITS = 100;
const MAX_STOP_RECORD = 65536;

const INITIATIVE = 'plan/current-initiative/initiative.md';
const LOCK = 'plan/.initiative-runner.lock';
const BUILD_LOG = 'plan/current/build-log.md';
const CONTROL = 'plan/.initiative-control';
const WORKTREES = 'plan/.initiative-worktrees';
const STEP_N = /^[1-9][0-9]{0,2}$/;
const ARCHIVE = 'plan/_archive';

class Stop extends Error {}

const cut = (text, max) => (text.length > max ? text.slice(0, max) : text);
// Local time as hh:mm, 24-hour and zero padded. Every printed line starts with it (0000388).
// RAVINTIO_REPLY_CLOCK (hh:mm) replaces the clock for tests (0000499).
const clock = () => {
  const given = /^([0-2][0-9]):([0-5][0-9])$/.exec(process.env.RAVINTIO_REPLY_CLOCK ?? '');
  if (given) return `${given[1]}:${given[2]}`;
  const d = new Date();
  return `${String(d.getHours()).padStart(2, '0')}:${String(d.getMinutes()).padStart(2, '0')}`;
};
const out = (line) => {
  try {
    writeSync(1, `${clock()} ${cut(line, MAX_LINE - 6)}\n`);
  } catch {
    // A closed pipe must not stop the watcher with a stack trace.
  }
};

function parseArgs(argv) {
  const opts = { root: process.cwd(), once: false, sinceLines: null, sinceCommit: null, sinceBytes: null, now: null, passes: 1, pollMs: POLL_MS };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--once') opts.once = true;
    else if (a === '--root' && argv[i + 1]) opts.root = argv[++i];
    else if (a === '--since-lines' && /^[0-9]{1,9}$/.test(argv[i + 1] || '')) opts.sinceLines = Number(argv[++i]);
    else if (a === '--since-commit' && /^[0-9a-f]{4,64}$/i.test(argv[i + 1] || '')) opts.sinceCommit = argv[++i];
    else if (a === '--since-bytes' && /^[0-9]{1,12}$/.test(argv[i + 1] || '')) opts.sinceBytes = Number(argv[++i]);
    else if (a === '--passes' && /^[1-9][0-9]{0,2}$/.test(argv[i + 1] || '')) opts.passes = Number(argv[++i]);
    else if (a === '--poll-ms' && /^[1-9][0-9]{0,5}$/.test(argv[i + 1] || '')) opts.pollMs = Number(argv[++i]);
    else if (a === '--now' && argv[i + 1] && !Number.isNaN(Date.parse(argv[i + 1]))) opts.now = Date.parse(argv[++i]);
    else throw new Stop(`I-C Run: Blocked: unknown argument "${a.slice(0, 40)}"`);
  }
  opts.root = resolve(opts.root);
  return opts;
}

// Reads "name: value" or "- **name:** value" lines, as initiative-run.mjs does.
function field(text, name) {
  const fm = text.match(/^---\r?\n[\s\S]*?\r?\n---\r?\n?/);
  const head = fm ? fm[0] : '';
  return fieldIn(text.slice(head.length), name) || fieldIn(head, name);
}

function fieldIn(text, name) {
  const re = new RegExp(`^\\s*(?:[-*]\\s+)?\\**${name}\\**\\s*:\\s*\\**\\s*\`?([^\`\\n]*?)\`?\\s*$`, 'mi');
  const m = text.match(re);
  if (!m) return '';
  const v = m[1].replace(/\s+#.*$/, '').trim();
  return /^(["']).*\1$/.test(v) ? v.slice(1, -1).trim() : v;
}

function isLink(path) {
  try {
    return lstatSync(path).isSymbolicLink();
  } catch {
    return false;
  }
}

// Throws a Stop if the path or any folder on the way down from root is a symlink.
function refuseLinks(root, rel) {
  let p = root;
  for (const part of rel.split('/')) {
    p = join(p, part);
    if (isLink(p)) throw new Stop('I-C Run: Blocked: refused a symlinked plan path');
  }
}

function readText(root, rel) {
  refuseLinks(root, rel);
  const file = join(root, rel);
  return existsSync(file) ? readFileSync(file, 'utf8') : null;
}

// The newest archived build log of one feature by modification time, as a relative path, or ''.
// Only a folder whose name starts with the feature id counts, so another step's archive never
// stands in for a running step (0000675). With no feature id it returns ''.
function newestArchived(root, featureId) {
  if (!featureId) return '';
  refuseLinks(root, ARCHIVE);
  const dir = join(root, ARCHIVE);
  if (!existsSync(dir)) return '';
  let best = '';
  let bestTime = -1;
  for (const name of readdirSync(dir)) {
    if (!name.startsWith(`${featureId}-`)) continue;
    const rel = `${ARCHIVE}/${name}/build-log.md`;
    if (isLink(join(dir, name))) throw new Stop('I-C Run: Blocked: refused a symlinked plan path');
    const file = join(root, rel);
    if (!existsSync(file)) continue;
    refuseLinks(root, rel);
    const t = statSync(file).mtimeMs;
    if (t > bestTime) {
      bestTime = t;
      best = rel;
    }
  }
  return best;
}

// The build log of a concurrent step: { rel, text }, with a null text when it has none. With no
// current log, the newest archived log of the step's own feature in its worktree stands in
// (0000735). Each read checks every path part from the main root for a symlink.
function stepBuildLog(root, n, featureId) {
  const tree = `${WORKTREES}/step-${n}`;
  const current = `${tree}/${BUILD_LOG}`;
  const text = readText(root, current);
  if (text !== null) return { rel: current, text };
  const archived = newestArchived(join(root, tree), featureId);
  if (!archived) return { rel: current, text };
  const rel = `${tree}/${archived}`;
  return { rel, text: readText(root, rel) };
}

// The number of the step that runs now: the newest plan/.initiative-logs/step-{n}.log by
// modification time. Attempt logs do not count. Returns '' if no step log exists (0000354).
function runningStep(root) {
  try {
    refuseLinks(root, LOGS);
    const dir = join(root, LOGS);
    let best = '';
    let bestTime = -1;
    for (const name of readdirSync(dir)) {
      const m = name.match(/^step-([0-9]{1,4})\.log$/);
      if (!m) continue;
      const time = statSync(join(dir, name)).mtimeMs;
      if (time > bestTime) {
        bestTime = time;
        best = m[1];
      }
    }
    return best;
  } catch (e) {
    if (e instanceof Stop) throw e;
    return '';
  }
}

// Concurrent steps: [{ n, running, ready }] in step order, for each control folder step-{n} that
// holds a running or ready file. Returns [] when no running file exists (0000379 REQ-006).
// A step in the merged set is skipped, whatever its control files hold (0000450 REQ-002).
function scanControl(root, merged) {
  refuseLinks(root, CONTROL);
  const dir = join(root, CONTROL);
  if (!existsSync(dir)) return [];
  const steps = [];
  for (const name of readdirSync(dir)) {
    const m = name.match(/^step-(.+)$/);
    if (!m || !STEP_N.test(m[1])) continue;
    if (merged.has(Number(m[1]))) continue;
    const rel = `${CONTROL}/${name}`;
    refuseLinks(root, rel);
    const running = existsSync(join(root, rel, 'running'));
    if (running) refuseLinks(root, `${rel}/running`);
    let ready = '';
    if (existsSync(join(root, rel, 'ready'))) {
      refuseLinks(root, `${rel}/ready`);
      ready = readFileSync(join(root, rel, 'ready'), 'utf8').trim();
      if (!/^[0-9]{1,9}$/.test(ready)) ready = '?';
    }
    if (running || ready) steps.push({ n: Number(m[1]), running, ready });
  }
  return steps.sort((a, b) => a.n - b.n);
}

function controlSteps(root, merged = new Set()) {
  const steps = scanControl(root, merged);
  return steps.some((s) => s.running) ? steps : [];
}

// The chart steps, or [] when the chart is missing, malformed, or has no steps table.
function chartSteps(text) {
  if (text === null) return [];
  try {
    return parseChart(text).steps;
  } catch {
    return [];
  }
}

function git(root, args) {
  const r = spawnSync('git', ['-C', root, ...args], { encoding: 'utf8' });
  return r.status === 0 ? r.stdout : '';
}

// Newest first: [{ sha, time (ms), subject }]. A range such as "abc..HEAD" is optional.
function readCommits(root, range = null, max = MAX_COMMITS) {
  const text = git(root, ['log', `-n${max}`, '--format=%H%x09%ct%x09%s', ...(range ? [range] : [])]);
  return text.split('\n').filter(Boolean).map((l) => {
    const [sha, ct, ...rest] = l.split('\t');
    return { sha, time: Number(ct) * 1000, subject: rest.join('\t') };
  });
}

function gitOk(root, args) {
  return spawnSync('git', ['-C', root, ...args], { encoding: 'utf8' }).status === 0;
}

function eventLine(line) {
  const t = line.trim().replace(/^[-*#>\s]+/, '');
  if (/\bBlocked:/.test(t) && !/\bComplete:/.test(t)) return t;
  if (/\bQuestion:/.test(t) && !/\bComplete:/.test(t)) return t;
  if (/\bResolved:/.test(t) && !/\bComplete:/.test(t)) return t;
  if (/\bComplete:/.test(t)) return t;
  return '';
}

// The key that counts an event (0000878 REQ-005). A Complete or Resolved line keys on its phase
// prefix and status, so a new time or new wording is the same event. A Blocked or Question line
// keys on its text without the leading time.
function eventKey(e) {
  const m = /^(?:[0-2][0-9]:[0-5][0-9]\s+)?(P[0-9]+\s[^:]+:)\s(Complete|Resolved):/.exec(e);
  if (m) return `${m[1]} ${m[2]}`;
  return e.replace(/^[0-2][0-9]:[0-5][0-9]\s+/, '');
}

// Returns, in file order, the first copy of each event key above its count in seen, and raises that
// count. A count never falls (0000735).
function newEvents(seen, lines) {
  const found = new Map();
  const added = [];
  for (const l of lines) {
    const e = eventLine(l);
    if (!e) continue;
    const k = eventKey(e);
    const n = (found.get(k) ?? 0) + 1;
    found.set(k, n);
    if (n <= (seen.get(k) ?? 0)) continue;
    seen.set(k, n);
    added.push(e);
  }
  return added;
}

// A record for a log on first sight. The first n lines count as seen: --since-lines, else all.
function seenRecord(opts, lines) {
  const seen = new Map();
  newEvents(seen, lines.slice(0, opts.sinceLines ?? lines.length));
  return seen;
}

function ago(ms) {
  const m = Math.max(0, Math.floor(ms / 60000));
  return m < 1 ? 'under 1 minute' : `${m} minute${m === 1 ? '' : 's'}`;
}

// The line a heartbeat quotes (0000840 REQ-003): the last line that starts with "- " above the
// "## Summary" heading, or the last such line when no heading exists. With no such line, the last
// non-empty line.
function lastEvent(lines) {
  const end = lines.findIndex((l) => /^##\s+Summary\b/.test(l));
  const body = end === -1 ? lines : lines.slice(0, end);
  const event = [...body].reverse().find((l) => l.startsWith('- '));
  return cut(event ?? ([...lines].reverse().find((l) => l.trim() !== '') ?? ''), MAX_TAIL);
}

// The time of an event line in ms, from a trailing "(hh:mm)" or a leading "hh:mm", read as local
// time on the day of now. A time after now yields null.
function eventTime(line, now) {
  const m = /\(([0-2][0-9]):([0-5][0-9])\)\s*$/.exec(line) ?? /^-?\s*([0-2][0-9]):([0-5][0-9])\s/.exec(line);
  if (!m || Number(m[1]) > 23) return null;
  const d = new Date(now);
  d.setHours(Number(m[1]), Number(m[2]), 0, 0);
  return d.getTime() > now ? null : d.getTime();
}

// The change age of a heartbeat: the later of the quoted event time and the file time.
function changeAge(lines, mtime, now) {
  if (mtime === null) return 'unknown';
  const t = eventTime(lastEvent(lines), now);
  return ago(now - Math.max(mtime, t ?? 0));
}

// The process list as lines, from one ps call with an argument array (0000840 REQ-004).
// RAVINTIO_WATCH_PS names the executable, for tests. It defaults to ps. A failed call yields [].
function processLines() {
  const r = spawnSync(process.env.RAVINTIO_WATCH_PS || 'ps', ['-axo', 'pid=,command='], { encoding: 'utf8' });
  return r.status === 0 && typeof r.stdout === 'string' ? r.stdout.split('\n') : [];
}

// The lines of an lsof call for one pid, or ''. RAVINTIO_WATCH_LSOF names the executable, for tests.
function cwdOf(pid) {
  const r = spawnSync(process.env.RAVINTIO_WATCH_LSOF || 'lsof', ['-a', '-d', 'cwd', '-p', String(pid), '-Fn'], { encoding: 'utf8' });
  if (r.status !== 0 || typeof r.stdout !== 'string') return '';
  return r.stdout.split('\n').find((l) => l.startsWith('n'))?.slice(1) ?? '';
}

// The time since a process started, from `ps -o etime= -p {pid}`, or 'unknown' (0000878 REQ-006).
function processAge(pid) {
  const r = spawnSync(process.env.RAVINTIO_WATCH_PS || 'ps', ['-o', 'etime=', '-p', String(pid)], { encoding: 'utf8' });
  const m = r.status === 0 && typeof r.stdout === 'string' ? /^\s*(?:(\d+)-)?(?:(\d+):)?(\d+):(\d+)\s*$/.exec(r.stdout) : null;
  if (!m) return 'unknown';
  return ago((((Number(m[1] ?? 0) * 24 + Number(m[2] ?? 0)) * 60 + Number(m[3])) * 60 + Number(m[4])) * 1000);
}

const suiteName = (line) => /\btest-[A-Za-z0-9._-]+\.sh\b/.exec(line)?.[0] ?? 'full suite';

// "suite running {name}, {age}" when a process runs under {dir}/.t/ravintio-clean-clone-*, or when
// a run-tests.sh or test-*.sh process has its working folder in {dir} (0000878 REQ-006). A clean
// clone wins. The name is the suite file of the command line, else "full suite". The clean-clone
// age is the time since the folder came into being. The worktree age is the process age.
function suiteRunning(dir, procs, now) {
  let real = dir;
  try {
    real = realpathSync(dir);
  } catch {
    // A missing folder keeps the given path.
  }
  const bases = new Set([dir, real]);
  for (const base of bases) {
    const prefix = `${base}/.t/ravintio-clean-clone-`;
    for (const line of procs) {
      const at = line.indexOf(prefix);
      if (at === -1) continue;
      const folder = /^[^/\s"']+/.exec(line.slice(at + prefix.length));
      let since = 'unknown';
      try {
        const st = statSync(`${prefix}${folder ? folder[0] : ''}`);
        since = ago(now - (st.birthtimeMs > 0 ? st.birthtimeMs : st.mtimeMs));
      } catch {
        // The folder is gone, so the age is unknown.
      }
      return `suite running ${suiteName(line)}, ${since}`;
    }
  }
  let checked = 0;
  for (const line of procs) {
    const m = /^\s*([0-9]+)\s/.exec(line);
    if (!m || !/\b(?:run-tests|test-[A-Za-z0-9._-]+)\.sh\b/.test(line) || checked >= MAX_CWD_CHECKS) continue;
    checked += 1;
    const cwd = cwdOf(m[1]);
    if (cwd && [...bases].some((b) => cwd === b || cwd.startsWith(`${b}/`))) return `suite running ${suiteName(line)}, ${processAge(m[1])}`;
  }
  return '';
}

const suiteBeat = (text) => (text ? `, ${text}` : '');

// The stop records of the driver (0000840 REQ-005): [{ n, line }] in step order. The record is
// plan/.initiative-logs/step-{n}.stop.json, JSON with a string line. The watcher reads it as
// data only. It skips a malformed, oversized, or symlinked record and a merged step.
function stopRecords(root, merged) {
  refuseLinks(root, LOGS);
  const dir = join(root, LOGS);
  if (!existsSync(dir)) return [];
  const found = [];
  for (const name of readdirSync(dir)) {
    const m = name.match(/^step-([0-9]{1,4})\.stop\.json$/);
    if (!m || merged.has(Number(m[1]))) continue;
    const file = join(dir, name);
    try {
      if (isLink(file) || statSync(file).size > MAX_STOP_RECORD) continue;
      const rec = JSON.parse(readFileSync(file, 'utf8'));
      const line = rec && typeof rec === 'object' && typeof rec.line === 'string' ? oneLine(rec.line) : '';
      if (line) found.push({ n: Number(m[1]), line });
    } catch {
      // A malformed or vanished record prints nothing.
    }
  }
  return found.sort((a, b) => a.n - b.n);
}

const stepStates = new Map();
const newLogState = () => ({ logPath: null, logOffset: 0, logRest: '' });
const state = { stopSeen: null, readySeen: null, lockPrev: null, serial: null, head: null, lastBeat: null, staleKey: null, logPath: null, logOffset: 0, logRest: '', waiting: false };

// Collapses control characters and whitespace runs to one space.
const oneLine = (text) => String(text).replace(/[\u0000-\u001f\u007f]+/g, ' ').replace(/\s+/g, ' ').trim();

// The first string input worth showing for a tool call.
function toolDetail(input) {
  if (!input || typeof input !== 'object') return '';
  for (const k of ['command', 'file_path', 'path', 'pattern', 'url', 'query', 'description', 'prompt']) {
    if (typeof input[k] === 'string' && input[k] !== '') return input[k];
  }
  return '';
}

// Turns one parsed stream event into zero or more summaries.
function summarise(event) {
  const out = [];
  if (!event || event.type !== 'assistant' || !event.message || !Array.isArray(event.message.content)) return out;
  for (const item of event.message.content) {
    if (!item || typeof item !== 'object') continue;
    if (item.type === 'tool_use' && typeof item.name === 'string') {
      const input = item.input || {};
      if (item.name === 'Task' || item.name === 'Agent') {
        out.push(`agent: started ${oneLine(input.subagent_type ?? '')} ${oneLine(input.description ?? '')}`.trim());
      } else {
        out.push(`tool: ${item.name} ${oneLine(toolDetail(input).split('\n')[0])}`.trim());
      }
    } else if (item.type === 'text' && typeof item.text === 'string' && item.text.trim() !== '') {
      out.push(`text: ${oneLine(item.text.trim().split('\n')[0])}`);
    }
  }
  return out;
}

// Prints the activity lines for stream events added to the step log since the last pass.
function activity(opts, rel, st = state, tag = '', merged = new Set()) {
  if (!existsSync(join(opts.root, rel))) return;
  refuseLinks(opts.root, rel);
  const file = join(opts.root, rel);
  const size = statSync(file).size;
  if (st.logPath !== rel) {
    st.logPath = rel;
    st.logOffset = Math.min(opts.sinceBytes ?? size, size);
    st.logRest = '';
  }
  if (size < st.logOffset) {
    st.logOffset = 0;
    st.logRest = '';
  }
  if (size === st.logOffset) return;
  const fd = openSync(file, 'r');
  let chunk;
  try {
    chunk = Buffer.alloc(size - st.logOffset);
    readSync(fd, chunk, 0, chunk.length, st.logOffset);
  } finally {
    closeSync(fd);
  }
  st.logOffset = size;
  const lines = (st.logRest + chunk.toString('utf8')).split('\n');
  st.logRest = lines.pop();
  for (const l of lines) {
    if (l.trim() === '') continue;
    let event;
    try {
      event = JSON.parse(l);
    } catch {
      const b = l.trim().match(/^(?:[0-9]{2}:[0-9]{2}\s+)?I-D Advance: Blocked: queue stopped on step ([0-9]+)/);
      if (b && !merged.has(Number(b[1]))) out(cut(`I-C Run: event: ${oneLine(l.trim())}`, MAX_ACTIVITY));
      continue;
    }
    for (const s of summarise(event)) out(cut(`I-C Run: activity: ${tag}${s}`, MAX_ACTIVITY));
  }
}

function pass(opts) {
  const root = opts.root;
  const now = opts.now ?? Date.now();
  refuseLinks(root, 'plan');

  const initText = readText(root, INITIATIVE);
  const lockHeld = existsSync(join(root, LOCK));
  refuseLinks(root, LOCK);
  if (initText === null && !lockHeld) {
    out('I-E Delivery: the lock and the initiative file are gone. The run is complete.');
    return true;
  }

  // With no plan/current/build-log.md the step has not written one yet. The watcher still reads
  // the newest archived log for events, but it skips the stale check (0000354).
  const hasCurrentLog = existsSync(join(root, BUILD_LOG));
  const chart = chartSteps(initText);
  const merged = new Set(chart.filter((c) => c.status === 'merged').map((c) => c.step));
  const mergedBeat = chart.length > 0 ? `, merged ${merged.size} of ${chart.length}` : '';

  // Ready events, tracked apart from running files. Ready files on the first pass count as seen.
  const readyNow = scanControl(root, merged).filter((s) => s.ready);
  if (state.readySeen === null) state.readySeen = new Set(readyNow.map((s) => s.n));
  else {
    for (const s of readyNow) {
      if (!state.readySeen.has(s.n)) out(`I-C Run: event: step ${s.n} ready PR #${s.ready}`);
    }
    state.readySeen = new Set(readyNow.map((s) => s.n));
  }

  // Stop events: one line for each new or changed stop record. Records on the first pass count as seen.
  const stopsNow = stopRecords(root, merged);
  if (state.stopSeen === null) state.stopSeen = new Map(stopsNow.map((r) => [r.n, r.line]));
  else {
    for (const r of stopsNow) {
      if (state.stopSeen.get(r.n) === r.line) continue;
      state.stopSeen.set(r.n, r.line);
      out(cut(`I-C Run: stop: step ${r.n}: ${r.line}`, MAX_ACTIVITY));
    }
  }

  // Driver exit: the lock was present on an earlier pass and is gone while the initiative remains.
  if (state.lockPrev === true && !lockHeld && initText !== null) out('I-C Run: event: driver exited');
  state.lockPrev = lockHeld;

  const steps = controlSteps(root, merged);
  const conc = steps.length > 0;
  if (!conc && !hasCurrentLog && !state.waiting) out('I-C Run: waiting for the build log');
  state.waiting = !conc && !hasCurrentLog;
  const position = initText === null ? '' : field(initText, 'position');
  const running = runningStep(root) || position;
  const runningFeature = chart.find((c) => String(c.step) === running)?.featureId ?? '';
  let rel = conc ? '' : hasCurrentLog ? BUILD_LOG : newestArchived(root, runningFeature);
  let logText = rel ? readText(root, rel) : null;
  if (logText === null) rel = '';
  const lines = logText === null ? [] : logText.split(/\r?\n/);
  while (lines.length && lines[lines.length - 1] === '') lines.pop();
  const mtime = rel ? statSync(join(root, rel)).mtimeMs : null;

  // Build log events.
  if (rel) {
    // The log heading names its feature, so each step's serial log has its own record.
    const title = lines.find((l) => l.startsWith('# ')) ?? '';
    if (state.serial === null) state.serial = new Map([[title, seenRecord(opts, lines)]]);
    else if (!state.serial.has(title)) state.serial.set(title, new Map());
    for (const e of newEvents(state.serial.get(title), lines)) out(`I-C Run: event: ${e}`);
  }

  // Concurrent steps: events and activity per step, each tagged with the step number.
  const stepLines = new Map();
  for (const s of steps) {
    const featureId = chart.find((c) => c.step === s.n)?.featureId ?? '';
    const { rel: brel, text } = stepBuildLog(root, s.n, featureId);
    const sl = text === null ? [] : text.split(/\r?\n/);
    while (sl.length && sl[sl.length - 1] === '') sl.pop();
    stepLines.set(s.n, { lines: sl, mtime: text === null ? null : statSync(join(root, brel)).mtimeMs });
    let st = stepStates.get(s.n);
    if (!st) {
      st = { ...newLogState(), seen: seenRecord(opts, sl) };
      stepStates.set(s.n, st);
    }
    for (const e of newEvents(st.seen, sl)) out(`I-C Run: event: step ${s.n}: ${e}`);
    activity(opts, `${LOGS}/step-${s.n}.log`, st, `step ${s.n}: `, merged);
  }

  // Step log activity.
  if (!conc && /^[0-9]{1,4}$/.test(running)) activity(opts, `${LOGS}/step-${running}.log`, state, '', merged);

  // Commit events. A last-seen commit that is not an ancestor of HEAD means the branch changed.
  const head = git(root, ['rev-parse', 'HEAD']).trim();
  if (/^[0-9a-f]{40,64}$/.test(head)) {
    const base = state.head ?? opts.sinceCommit;
    if (base && !head.startsWith(base)) {
      if (gitOk(root, ['merge-base', '--is-ancestor', base, 'HEAD'])) {
        for (const c of readCommits(root, `${base}..HEAD`).reverse()) out(`I-C Run: event: commit ${c.sha.slice(0, 7)} ${c.subject}`);
      } else {
        const branch = git(root, ['branch', '--show-current']).trim();
        out(`I-C Run: event: branch changed to ${oneLine(branch) || 'a detached HEAD'}`);
      }
    }
    state.head = head;
  }

  // The process list, read once and only when a heartbeat or the stale check needs it.
  let procs = null;
  const suiteOf = (dir) => suiteRunning(dir, (procs ??= processLines()), now);

  // Stale log: report each stale state once. A quiet log during a suite run is not stale (0000840).
  const [latest] = readCommits(root, null, 1);
  if (!conc && hasCurrentLog && mtime !== null && latest && latest.time - mtime >= STALE_MS && now - mtime > STALE_MS && !suiteOf(root)) {
    const key = `${mtime}:${latest.sha}`;
    if (key !== state.staleKey) {
      state.staleKey = key;
      out(`I-C Run: stale: the build log has not changed for ${ago(now - mtime)} and a commit is ${ago(latest.time - mtime)} newer than it`);
    }
  }

  // Heartbeat.
  if (opts.once || state.lastBeat === null || now - state.lastBeat >= HEARTBEAT_MS) {
    state.lastBeat = now;
    if (conc) {
      for (const s of steps) {
        if (s.ready) {
          out(`I-C Run: heartbeat: step ${s.n}, ready PR #${s.ready}${mergedBeat}`);
          continue;
        }
        const { lines: sl, mtime: sm } = stepLines.get(s.n);
        if (sm === null) {
          out(`I-C Run: heartbeat: step ${s.n}: no build log yet, lock ${lockHeld ? 'held' : 'free'}${mergedBeat}`);
          continue;
        }
        let ph = 'none';
        for (const l of sl) {
          const m = l.match(/^###\s+(P[0-9]+):/);
          if (m) ph = m[1];
        }
        const lastLine = lastEvent(sl);
        out(`I-C Run: heartbeat: step ${s.n}, phase ${ph}, last "${lastLine}", last change ${changeAge(sl, sm, now)} ago${suiteBeat(suiteOf(join(root, WORKTREES, `step-${s.n}`)))}, lock ${lockHeld ? 'held' : 'free'}${mergedBeat}`);
      }
      return false;
    }
    const step = runningStep(root) || (initText === null ? 'none' : field(initText, 'position') || 'unknown');
    if (logText === null) {
      out(`I-C Run: heartbeat: step ${step}: no build log yet, lock ${lockHeld ? 'held' : 'free'}${mergedBeat}`);
      return false;
    }
    let phase = 'none';
    for (const l of lines) {
      const m = l.match(/^###\s+(P[0-9]+):/);
      if (m) phase = m[1];
    }
    const last = lastEvent(lines);
    const since = changeAge(lines, mtime, now);
    out(`I-C Run: heartbeat: step ${step}, phase ${phase}, last "${last}", last change ${since} ago${suiteBeat(suiteOf(root))}, lock ${lockHeld ? 'held' : 'free'}${mergedBeat}`);
  }
  return false;
}

function main() {
  let opts;
  try {
    opts = parseArgs(process.argv.slice(2));
  } catch (e) {
    if (e instanceof Stop) {
      out(e.message);
      process.exit(1);
    }
    throw e;
  }
  const run = () => {
    try {
      return pass(opts);
    } catch (e) {
      if (e instanceof Stop) {
        out(e.message);
        process.exit(1);
      }
      throw e;
    }
  };
  if (opts.once) {
    for (let i = 0; i < opts.passes; i++) if (run()) break;
    process.exit(0);
  }
  if (run()) process.exit(0);
  const timer = setInterval(() => {
    if (run()) {
      clearInterval(timer);
      process.exit(0);
    }
  }, opts.pollMs);
}

main();
