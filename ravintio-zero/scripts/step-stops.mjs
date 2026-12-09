// step-stops.mjs - reads the step build log for the driver (0000737, ADR 0389). It keeps a stop live
// while a step session runs, and it finds a session that ended on a Resolved: line.
//
// A step can rewrite its own Blocked: or Question: line before the session ends. The driver reads
// the step build log while the session runs. It records an open line with the count of Resolved:
// lines. The stop stays live until the log holds more Resolved: lines than the record.
//
// The record is plan/.initiative-logs/step-{position}.stop.json under the main root, with mode 600.
// It holds featureId, line, and resolved. The line is data only. It never reaches a shell or a path.
//
// The driver reads the log at both ends of a session. A real log ends with template text, so the
// last added line counts and the end of the file does not. The driver first drops the template
// comments and the Summary section from both texts. Lines appended after the Summary table stay.
// The added lines are the lines of the end text that the start text does not account for. A blank
// line and a bare "---" divider never count as added.
//
// Exports:
//   MAX_LINE                              the longest line the driver prints or records
//   blockIn(text)                         the open Blocked: or Question: line, or null
//   archivedLog(root, featureId, since)   the archived build log of the feature, or ''
//   openStopRecord(root, position, featureId)
//                                         { observe(cwd, since), line() }, or null when the
//                                         record path is a symlink
//   removeStopRecord(root, position)      removes the record
//   sessionLog(cwd, featureId)            the step build log, '' when none exists, or null when
//                                         the driver cannot read it
//   endsOnResolve(start, end)             true when the last added line is a Resolved: line

import { existsSync, lstatSync, mkdirSync, readFileSync, readdirSync, realpathSync, renameSync, rmSync, writeFileSync } from 'node:fs';
import { dirname, isAbsolute, join, relative } from 'node:path';

export const MAX_LINE = 500;
const LOGS = 'plan/.initiative-logs';
const BUILD_LOG = 'plan/current/build-log.md';
const ARCHIVE = 'plan/_archive';

// A Blocked: or Question: line. It may carry a list marker, an hh:mm time, and a short prefix,
// such as "13:41 I-D Advance: " (0000440).
const BLOCK_LINE = /^\s*(?:[-*+]\s+)?(?:\d{1,2}:\d{2}\s+)?(?:[^:\n]{1,30}:\s+)?(?:Blocked:|Question:)/;
const RESOLVED_LINE = /^\s*(?:[-*+]\s+)?Resolved:/;

// Template text in a build log. A comment opens at the start of a line, and its first "-->" ends a
// line. The Summary section is its heading, then the blank lines and table rows below it.
const COMMENT = /^<!--(?:(?!-->)[\s\S])*-->[ \t]*\r?$/gm;
const SUMMARY = /^## Summary[^\n]*(?:\n|$)(?:[ \t]*\r?\n|\|[^\n]*(?:\n|$))*/m;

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

// Returns the text of the step build log, or null. If the live log is gone, the archived log of
// the step stands in. A symlinked or unreadable log returns null.
function stepLog(cwd, featureId, since) {
  try {
    if (isLink(join(cwd, 'plan')) || isLink(join(cwd, dirname(BUILD_LOG)))) return null;
    let file = join(cwd, BUILD_LOG);
    const st = lstatSync(file, { throwIfNoEntry: false });
    if (!st) file = archivedLog(cwd, featureId, since);
    else if (!st.isFile() || !within(cwd, file)) return null;
    return file ? readFileSync(file, 'utf8') : null;
  } catch {
    return null;
  }
}

// True when neither a live log nor an archived log of the feature exists. A symlinked folder and a
// failed read return false.
function noLog(cwd, featureId) {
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
  return stepLog(cwd, featureId, 0) ?? (noLog(cwd, featureId) ? '' : null);
}

const logLines = (text) => text.replace(COMMENT, '').replace(SUMMARY, '').split(/\r?\n/);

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
    return line ? { featureId, line, resolved: r.resolved } : null;
  } catch {
    return null;
  }
}

// Writes the record through a temp file and a rename, unless the file already holds it. A failed
// write keeps the record in memory, and the next read tries again.
function saveRecord(root, position, record) {
  const file = recordPath(root, position);
  const tmp = `${file}.${process.pid}.tmp`;
  const body = `${JSON.stringify(record)}\n`;
  try {
    if (refused(root, file)) return;
    if (lstatSync(file, { throwIfNoEntry: false })?.isFile() && readFileSync(file, 'utf8') === body) return;
    mkdirSync(dirname(file), { recursive: true, mode: 0o700 });
    rmSync(tmp, { force: true });
    writeFileSync(tmp, body, { mode: 0o600, flag: 'wx' });
    renameSync(tmp, file);
  } catch {
    rmSync(tmp, { force: true });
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
export function openStopRecord(root, position, featureId) {
  const file = recordPath(root, position);
  if (isLink(file)) return null;
  let record = loadRecord(file, featureId);
  return {
    observe(cwd, since) {
      // A held record reads an archived log of any age. An appended line leaves the folder time as
      // it was, and a Resolved: line there must still clear the record.
      const text = stepLog(cwd, featureId, record ? 0 : since);
      if (text !== null) {
        const resolved = resolvedCount(text);
        if (record && resolved > record.resolved) {
          record = null;
          removeStopRecord(root, position);
        }
        const live = blockIn(text);
        if (live) record = { featureId, line: live, resolved: Math.max(resolved, record?.resolved ?? 0) };
      }
      if (record) saveRecord(root, position, record);
    },
    line: () => record?.line ?? null,
  };
}
