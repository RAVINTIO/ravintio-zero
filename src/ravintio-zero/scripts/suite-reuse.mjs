#!/usr/bin/env node
// Says if P3 may reuse a saved full suite run (0000747 REQ-003, ADR-0386).
//
// Usage: node suite-reuse.mjs check <output>
//   <output>  the saved output of a clean-clone-test.mjs run. 50 MB or less.
//
// The script prints "reuse: {sha}" and exits 0 only if all of these hold:
//   - The head line is line 1, or line 2 after an "OS gap:" line.
//   - Its command is: sh -c {what baseline-command.mjs prints at the repo top}.
//   - The output has a "Feature suites:" totals line and no "Shard i of n" line.
//     The final summary block runs from the last totals line to the exit line.
//     Only that block counts for the failed-suite list and the verdict. It
//     holds no "Changed paths:", "Changed skills:", or "Undiscovered files:"
//     line, and a verdict line in it matches the exit code (0000894 REQ-004).
//   - The last line is the exit line. A host task file may add one trailer,
//     "[exited with code N]", where N equals the code of the exit line.
//   - The exit code is 0, or it is 1 and the output lists a failed suite.
//   - No tracked or untracked file outside plan/current/ differs from {sha}.
//     HEAD does not differ from {sha} there either. Each git call ignores
//     replace refs and core.fsmonitor (0000894 REQ-005).
// In every other case it prints "run: {reason}" and exits 1. Bad usage exits 2.
// It never prints lines from the output file.

import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import { hasTotalsLine, parseFailedSuites } from './baseline-failures.mjs';

const MAX_BYTES = 50 * 1024 * 1024;
const BASELINE_SCRIPT = path.join(path.dirname(fileURLToPath(import.meta.url)), 'baseline-command.mjs');
const SKIPPED = 'plan/current/';

// A reason is fixed text, so that no line of the output file reaches the verdict.
class Doubt extends Error {}
const need = (condition, reason) => { if (!condition) throw new Doubt(reason); };

const run = (file, args, cwd) => execFileSync(file, args, { cwd, encoding: 'utf8', maxBuffer: MAX_BYTES, stdio: ['ignore', 'pipe', 'pipe'] });
// Local git settings must not hide a changed file: skip replace refs and the file system monitor.
const GIT_SAFE = ['--no-replace-objects', '-c', 'core.fsmonitor=false', '-c', 'core.untrackedCache=false'];
const git = (args, cwd) => run('git', [...GIT_SAFE, ...args], cwd);

function readOutput(file) {
  let stat;
  try { stat = fs.statSync(file); } catch { throw new Doubt('cannot read the output file'); }
  need(stat.isFile(), 'the output path is not a file');
  need(stat.size <= MAX_BYTES, 'the output file is over 50 MB');
  return fs.readFileSync(file, 'utf8');
}

function parseHead(line) {
  const match = /^clean-clone-test: head ([0-9a-f]{40}|[0-9a-f]{64}) command (\[.*\])$/.exec(line ?? '');
  need(match, 'no head line at the start of the output');
  let command;
  try { command = JSON.parse(match[2]); } catch { throw new Doubt('the head line command is not JSON'); }
  need(Array.isArray(command) && command.every((a) => typeof a === 'string'), 'the head line command is not a list of strings');
  return { sha: match[1], command };
}

function treeMoved(sha, top) {
  const list = (args) => git(args, top).split('\0').filter(Boolean);
  const diff = ['diff', '--no-renames', '--ignore-submodules=none', '--name-only', '-z'];
  const changed = [
    ...list([...diff, sha, '--']),
    ...list([...diff, '--cached', sha, '--']),
    ...list([...diff, sha, 'HEAD', '--']),
    ...list(['ls-files', '--others', '--exclude-standard', '-z']),
    // A lower-case tag or "S" marks a file whose edits git does not report.
    ...list(['ls-files', '-v', '-z']).filter((e) => /^[a-zS] /.test(e)).map((e) => e.slice(2)),
  ];
  return changed.some((name) => !name.startsWith(SKIPPED));
}

// The code of the exit line, or null. Only the host trailer with the same code
// and blank lines may follow that line.
function exitCode(lines) {
  const tail = [...lines];
  const trailer = /^\[exited with code (\d+)\]$/.exec(tail[tail.length - 1] ?? '');
  if (trailer) {
    tail.pop();
    while (tail.length && tail[tail.length - 1] === '') tail.pop();
  }
  const exit = /^clean-clone-test: exit (\d+)$/.exec(tail[tail.length - 1] ?? '');
  if (!exit || (trailer && trailer[1] !== exit[1])) return null;
  return exit[1];
}

// The lines from the last totals line to the end, as one string.
function finalSummary(lines) {
  let start = -1;
  lines.forEach((line, i) => { if (/^Feature suites:/.test(line)) start = i; });
  need(start >= 0, 'the output has no totals line of its own');
  return lines.slice(start).join('\n');
}

function check(file) {
  const lines = readOutput(file).split(/\r?\n/);
  while (lines.length && lines[lines.length - 1] === '') lines.pop();
  const { sha, command } = parseHead(lines[0]?.startsWith('OS gap: ') ? lines[1] : lines[0]);

  const top = git(['rev-parse', '--show-toplevel'], process.cwd()).replace(/\r?\n$/, '');
  const baseline = run(process.execPath, [BASELINE_SCRIPT], top).replace(/\r?\n$/, '');
  need(JSON.stringify(command) === JSON.stringify(['sh', '-c', baseline]), 'the run used a command other than the baseline command');

  const text = lines.join('\n');
  need(hasTotalsLine(text), 'the output has no totals line, so the run did not finish');
  need(!/^Shard \d+ of \d+$/m.test(text), 'the run covered one shard only');
  const exit = exitCode(lines);
  need(exit !== null, 'the output does not end with the exit line');
  need(exit === '0' || exit === '1', 'the run ended with a code other than 0 or 1');
  const summary = finalSummary(lines);
  need(!/^(Changed paths|Changed skills|Undiscovered files):/m.test(summary), 'the final summary reports a changed path, a changed skill, or an undiscovered file');
  const verdict = /^(All tests passed\.|One or more tests failed\.)$/m.exec(summary);
  need(!verdict || (verdict[1] === 'All tests passed.') === (exit === '0'), 'the verdict of the final summary does not match the exit code');
  need(exit === '0' || parseFailedSuites(summary).length > 0, 'the run failed and the final summary lists no failed suite');

  try { git(['cat-file', '-e', `${sha}^{commit}`], top); } catch { throw new Doubt('the tested commit is unknown here'); }
  need(!treeMoved(sha, top), 'a file outside plan/current/ differs from the tested commit');
  return sha;
}

const [mode, file, ...rest] = process.argv.slice(2);
if (mode !== 'check' || !file || rest.length) {
  process.stderr.write('suite-reuse: usage: node suite-reuse.mjs check <output>\n');
  process.exitCode = 2;
} else {
  try {
    process.stdout.write(`reuse: ${check(file)}\n`);
  } catch (err) {
    process.stdout.write(`run: ${err instanceof Doubt ? err.message : 'the check could not finish'}\n`);
    process.exitCode = 1;
  }
}
