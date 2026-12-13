// step-stops.mjs - reads the step build log for the driver (0000737, ADR 0389). It keeps a stop live
// while a step session runs, and it finds a session that ended on a Resolved: line.
//
// A step can rewrite its own Blocked: or Question: line before the session ends. The driver reads
// the step build log while the session runs. It records an open line with the count of Resolved:
// lines. The stop stays live until the log holds more Resolved: lines than the record.
//
// The driver reads at most 2 MB of a build log, from its tail. The comment and Summary scanners run
// in time that grows in a straight line with the log size.
//
// The record is plan/.initiative-logs/step-{position}.stop.json under the main root, with mode 600.
// It holds featureId, line, and resolved. The optional logTime is the creation time of the build log
// that the stop came from. A log made before that time belongs to an older attempt and never clears
// the record. A record with no logTime binds to nothing until the next save. The line is data only.
// It never reaches a shell or a path.
// A failed save never throws. The stop stays in memory, and warn gets one line for each record.
//
// The driver reads the log at both ends of a session. A real log ends with template text, so the
// last added line counts and the end of the file does not. The driver first drops the template
// comments and the Summary section from both texts. Lines appended after the Summary table stay.
// The added lines are the lines of the end text that the start text does not account for. A blank
// line and a bare "---" divider never count as added.
//
// Exports:
//   MAX_LINE                              the longest line the driver prints or records
//   RESOLVED_LINE                         the pattern of a Resolved: line, with its optional marker, time, and prefix
//   MAX_LOG                               2 MB, the most of a build log that the driver reads
//   blockIn(text)                         the open Blocked: or Question: line, or null
//   archivedLog(root, featureId, since)   the archived build log of the feature, or ''
//   openStopRecord(root, position, featureId, warn)
//                                         { observe(cwd, since), noteReply(reply), line() }, or
//                                         null when the record path is a symlink. noteReply
//                                         records a stop line that ends a session result, for a
//                                         step that wrote no build log (0000840).
//   removeStopRecord(root, position)      removes the record
//   noLog(cwd, featureId)                 true when neither a live nor an archived build log exists
//   sessionLog(cwd, featureId)            the step build log, '' when none exists, or null when
//                                         the driver cannot read it
//   logLines(text)                        the lines of a log text without template text
//   readLog(file)                         the text of a log file, from its last MAX_LOG bytes
//   endsOnResolve(start, end)             true when the last added line is a Resolved: line

import { closeSync, existsSync, fstatSync, lstatSync, mkdirSync, openSync, readFileSync, readSync, readdirSync, realpathSync, renameSync, rmSync, writeFileSync } from 'node:fs';
import { dirname, isAbsolute, join, relative } from 'node:path';

export const MAX_LINE = 500;
export const MAX_LOG = 2 * 1024 * 1024;
const LOGS = 'plan/.initiative-logs';
const BUILD_LOG = 'plan/current/build-log.md';
const ARCHIVE = 'plan/_archive';

// A Blocked: or Question: line. It may carry a list marker, an hh:mm time, and a short prefix,
// such as "13:41 I-D Advance: " (0000440).
const BLOCK_LINE = /^\s*(?:[-*+]\s+)?(?:\d{1,2}:\d{2}\s+)?(?:[^:\n]{1,30}:\s+)?(?:Blocked:|Question:)/;
// A Resolved: line allows the same optional marker, time, and prefix as BLOCK_LINE (0000878).
export const RESOLVED_LINE = /^\s*(?:[-*+]\s+)?(?:\d{1,2}:\d{2}\s+)?(?:[^:\n]{1,30}:\s+)?Resolved:/;

// Template text in a build log. A comment opens at the start of a line, and its first "-->" ends a
// line. The Summary section is its heading, then the blank lines and table rows below it. Both
// scanners walk the text once, so the time grows in a straight line with the size (0000840, S-005).
const COMMENT_OPEN = '<!--';
const COMMENT_CLOSE = '-->';
const BLANK_TAIL = /^[ \t]*\r?$/;

// Drops each comment that opens a line and whose first "-->" ends a line. The line break after it
// stays. A comment that never closes stays in the text.
function stripComments(text) {
  let out = '';
  let kept = 0;
  let close = -1;
  let pos = 0;
  while (pos < text.length) {
    let eol = text.indexOf('\n', pos);
    if (eol < 0) eol = text.length;
    if (text.startsWith(COMMENT_OPEN, pos)) {
      // The first close after this open. Later opens reuse a close that still lies ahead.
      if (close !== -2 && close < pos + COMMENT_OPEN.length) {
        close = text.indexOf(COMMENT_CLOSE, pos + COMMENT_OPEN.length);
        if (close < 0) close = -2;
      }
      if (close >= 0) {
        const end = close + COMMENT_CLOSE.length;
        let lineEnd = text.indexOf('\n', end);
        if (lineEnd < 0) lineEnd = text.length;
        if (BLANK_TAIL.test(text.slice(end, lineEnd))) {
          out += text.slice(kept, pos);
          kept = lineEnd;
          pos = lineEnd;
          continue;
        }
      }
    }
    pos = eol + 1;
  }
  return out + text.slice(kept);
}

// Drops the first "## Summary" heading, then the blank lines and table rows that follow it.
function stripSummary(text) {
  let pos = 0;
  while (pos < text.length) {
    let eol = text.indexOf('\n', pos);
    if (eol < 0) eol = text.length;
    if (text.startsWith('## Summary', pos)) {
      let end = Math.min(eol + 1, text.length);
      while (end < text.length) {
        let next = text.indexOf('\n', end);
        const line = text.slice(end, next < 0 ? text.length : next);
        if (line.startsWith('|')) end = next < 0 ? text.length : next + 1;
        else if (next >= 0 && BLANK_TAIL.test(line)) end = next + 1;
        else break;
      }
      return text.slice(0, pos) + text.slice(end);
    }
    pos = eol + 1;
  }
  return text;
}

// Reads a build log. A log over MAX_LOG bytes reads from its last MAX_LOG bytes, and the partial
// first line drops out (0000840, S-006).
export function readLog(file) {
  const fd = openSync(file, 'r');
  try {
    const size = fstatSync(fd).size;
    if (size <= MAX_LOG) return readFileSync(fd, 'utf8');
    const buf = Buffer.alloc(MAX_LOG);
    let got = 0;
    while (got < MAX_LOG) {
      const n = readSync(fd, buf, got, MAX_LOG - got, size - MAX_LOG + got);
      if (n === 0) break;
      got += n;
    }
    const text = buf.subarray(0, got).toString('utf8');
    return text.slice(text.indexOf('\n') + 1);
  } finally {
    closeSync(fd);
  }
}

// Returns the last Blocked: or Question: line when no Resolved: line follows it, else null.
export function blockIn(text) {
  let last = null;
  for (const line of text.split(/\r?\n/)) {
    if (BLOCK_LINE.test(line)) last = line.trim();
    else if (RESOLVED_LINE.test(line)) last = null;
  }
  return last === null ? null : last.slice(0, MAX_LINE);
}

const resolvedCount = (text) => text.split(/\r?\n/).filter((line) => RESOLVED_LINE.test(line)).length;

function isLink(path) {
  try {
    return lstatSync(path).isSymbolicLink();
  } catch {
    return false;
  }
}

// True when the real path of the file stays under the real path of the folder.
function within(dir, file) {
  const rel = relative(realpathSync(dir), realpathSync(file));
  return !rel.startsWith('..') && !isAbsolute(rel);
}

// Returns the build log in the newest folder under plan/_archive/ whose name starts with the
// feature id and that changed after the step started, or ''. Skips symlinks and paths that leave
// the archive folder.
export function archivedLog(root, featureId, since) {
  if (!featureId) return '';
  try {
    const dir = join(root, ARCHIVE);
    if (isLink(join(root, 'plan')) || isLink(dir) || !existsSync(dir)) return '';
    const names = readdirSync(dir).filter((n) => n.startsWith(featureId)).sort();
    for (let i = names.length - 1; i >= 0; i--) {
      const folder = join(dir, names[i]);
      const st = lstatSync(folder);
      if (st.isSymbolicLink() || !st.isDirectory()) continue;
      if (st.mtimeMs < since) return '';
      const file = join(folder, 'build-log.md');
      const fst = lstatSync(file);
      if (fst.isSymbolicLink() || !fst.isFile()) return '';
      return within(dir, file) ? file : '';
    }
  } catch {
    // A missing folder or log means no archived log.
  }
  return '';
}

// The creation time of a file, or its change time where the platform keeps no creation time.
const madeAt = (st) => (st.birthtimeMs > 0 ? st.birthtimeMs : st.ctimeMs);

// Returns { text, time } for the step build log, or null. time is the creation time of the file.
// If the live log is gone, the archived log of the step stands in. A symlinked or unreadable log
// returns null.
function stepLog(cwd, featureId, since) {
  try {
    if (isLink(join(cwd, 'plan')) || isLink(join(cwd, dirname(BUILD_LOG)))) return null;
    let file = join(cwd, BUILD_LOG);
    const st = lstatSync(file, { throwIfNoEntry: false });
    if (!st) file = archivedLog(cwd, featureId, since);
    else if (!st.isFile() || !within(cwd, file)) return null;
    return file ? { text: readLog(file), time: madeAt(lstatSync(file)) } : null;
  } catch {
    return null;
  }
}

// True when neither a live log nor an archived log of the feature exists. A symlinked folder and a
// failed read return false.
export function noLog(cwd, featureId) {
  try {
    const archive = join(cwd, ARCHIVE);
    if ([join(cwd, 'plan'), join(cwd, dirname(BUILD_LOG)), archive].some(isLink)) return false;
    if (lstatSync(join(cwd, BUILD_LOG), { throwIfNoEntry: false })) return false;
    if (!featureId || !existsSync(archive)) return true;
    return !readdirSync(archive)
      .filter((n) => n.startsWith(featureId))
      .some((n) => lstatSync(join(archive, n, 'build-log.md'), { throwIfNoEntry: false }));
  } catch {
    return false;
  }
}

// Returns the build log of the step at one end of a session. It returns '' when no log exists and
// null when the driver cannot read the log. An archived log of any age counts, so both ends of a
// session read the same file.
export function sessionLog(cwd, featureId) {
  return stepLog(cwd, featureId, 0)?.text ?? (noLog(cwd, featureId) ? '' : null);
}

export const logLines = (text) => stripSummary(stripComments(text)).split(/\r?\n/);

// Returns the lines of the end text that the start text does not account for, in file order. Each
// start line accounts for one equal end line. Template text, blank lines, and dividers drop out.
function addedLines(start, end) {
  const left = new Map();
  for (const line of logLines(start)) left.set(line, (left.get(line) ?? 0) + 1);
  return logLines(end).filter((line) => {
    const known = left.get(line) ?? 0;
    if (known > 0) left.set(line, known - 1);
    return known === 0 && !['', '---'].includes(line.trim());
  });
}

// True when the last line that a session added to the build log is a Resolved: line. A session
// with no readable log at either end adds nothing.
export function endsOnResolve(start, end) {
  if (start === null || end === null) return false;
  const last = addedLines(start, end).at(-1);
  return last !== undefined && RESOLVED_LINE.test(last);
}

const recordPath = (root, position) => join(root, LOGS, `step-${position}.stop.json`);
const refused = (root, file) => [join(root, 'plan'), join(root, LOGS), file].some(isLink);

// Returns the record on disk, or null for a missing or malformed one, or for another feature.
function loadRecord(file, featureId) {
  try {
    if (!lstatSync(file).isFile()) return null;
    const r = JSON.parse(readFileSync(file, 'utf8'));
    if (r.featureId !== featureId || !Number.isSafeInteger(r.resolved) || r.resolved < 0) return null;
    const line = blockIn(r.line);
    if (!line) return null;
    const held = { featureId, line, resolved: r.resolved };
    if (Number.isFinite(r.logTime) && r.logTime >= 0) held.logTime = r.logTime;
    return held;
  } catch {
    return null;
  }
}

// Writes the record through a temp file and a rename, unless the file already holds it. It never
// throws. It returns false when the save failed, and the next read tries again.
function saveRecord(root, position, record) {
  const file = recordPath(root, position);
  const tmp = `${file}.${process.pid}.tmp`;
  const body = `${JSON.stringify(record)}\n`;
  try {
    if (refused(root, file)) return false;
    if (lstatSync(file, { throwIfNoEntry: false })?.isFile() && readFileSync(file, 'utf8') === body) return true;
    mkdirSync(dirname(file), { recursive: true, mode: 0o700 });
    rmSync(tmp, { force: true });
    writeFileSync(tmp, body, { mode: 0o600, flag: 'wx' });
    renameSync(tmp, file);
    return true;
  } catch {
    try {
      rmSync(tmp, { force: true });
    } catch {
      // A temp file that stays is not a stop.
    }
    return false;
  }
}

export function removeStopRecord(root, position) {
  const file = recordPath(root, position);
  try {
    if (!refused(root, file)) rmSync(file, { force: true });
  } catch {
    // A record that stays keeps the stop.
  }
}

// Opens the stop record of one step. The record also lives in memory, so a deleted file removes
// no stop during a run. observe never throws.
export function openStopRecord(root, position, featureId, warn = () => {}) {
  const file = recordPath(root, position);
  if (isLink(file)) return null;
  let record = loadRecord(file, featureId);
  // One warning for each record, however often a save fails (0000840, S-001).
  let warned = false;
  const save = () => {
    if (saveRecord(root, position, record) || warned) return;
    warned = true;
    try {
      warn(`I-C Run: warning: could not save the stop record for step ${position}`);
    } catch {
      // A warning that fails to print must not lose the stop.
    }
  };
  return {
    observe(cwd, since) {
      // A held record reads an archived log of any age. An appended line leaves the folder time as
      // it was, and a Resolved: line there must still clear the record.
      const log = stepLog(cwd, featureId, record ? 0 : since);
      // A log made before the log of the record belongs to an older attempt. It changes nothing.
      if (log !== null && !(record?.logTime !== undefined && log.time < record.logTime)) {
        const resolved = resolvedCount(log.text);
        if (record && resolved > record.resolved) {
          record = null;
          removeStopRecord(root, position);
        }
        const live = blockIn(log.text);
        if (live) record = { featureId, line: live, resolved: Math.max(resolved, record?.resolved ?? 0), logTime: log.time };
      }
      if (record) save();
    },
    // Records the stop line that ends a session result when the step wrote no build log (0000840).
    noteReply(reply) {
      const last = String(reply ?? '').split(/\r?\n/).filter((l) => l.trim() !== '').at(-1);
      const line = last === undefined ? null : blockIn(last);
      if (!line) return;
      record = { featureId, line, resolved: record?.resolved ?? 0 };
      save();
    },
    line: () => record?.line ?? null,
  };
}
