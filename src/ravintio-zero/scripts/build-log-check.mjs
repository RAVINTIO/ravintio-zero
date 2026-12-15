#!/usr/bin/env node
/**
 * build-log-check.mjs — deterministic check of a finished build log
 * (feature 0000248, ADR-001). Ship runs it in Step 3, before Archive.
 *
 * Usage: node build-log-check.mjs [buildLogPath]   (default: plan/current/build-log.md)
 *        node build-log-check.mjs --unit <unit> [buildLogPath]
 *
 * Unit mode runs check 7 only and reports the findings of that unit (0000746).
 * A unit with no "Done:" line outside a code fence is a finding. The unit name
 * is matched exactly.
 *
 * Checks:
 *   1. Phases P0 to P4 each have a "### P<n>:" block, unless a line
 *      "Skipped: P<n>" marks the phase as skipped.
 *   2. Each block has a readable Start and End, and a whole-number Wall clock.
 *   3. Wall clock is within one minute of End minus Start.
 *   4. The Summary "Total wall clock" row is filled and not "not recorded".
 *   5. A closed block (its End holds a time) holds a "Complete: P<n>" line,
 *      unless a "Skipped: P<n>" line excuses the phase (0000358).
 *   6. No logged time is later than the commit that adds its line, with a
 *      margin of 5 seconds for clock skew (0000746). A line not yet committed,
 *      or a log outside git, is compared with the current clock (0000358).
 *      The finding names the line, the logged time, and the commit or clock time.
 *
 *   7. Every "GREEN: {unit}" line has an earlier "RED: {unit}" line, and every
 *      "Done: {unit} (..., inline, ...)" line has both markers (0000386). A "Done:" line of class docs needs both markers too (0000580).
 *      A "Skipped: RED {unit} (...)" line counts as the RED line of that unit (0000842).
 *      A unit name is the text between the marker and " (".
 *
 *   8. Each "Resolved:" line, and each "Rework:" line, has a "Postmortem:" line
 *      that names a record. The record exists and passes postmortem-check.mjs
 *      (0000392). A "Postmortem:" line that names a REQ-nnn covers that
 *      requirement. Any other "Postmortem:" line covers one "Resolved:" line
 *      or one "Rework:" line that names no requirement.
 *      A "Pin update: {suite}: ..." line needs no postmortem when the
 *      execution-plan.md beside the log names the suite file (0000629).
 *
 *   9. Every Decisions row of the initiative chart that names this step has a
 *      "Decision applied (initiative chart): {fork}" line or a "Decision not
 *      applicable (initiative chart): {fork}" line (0000487). The chart is
 *      plan/current-initiative/initiative.md under the project root. The step is
 *      the chart row whose Feature id equals the log's Feature ID. A missing
 *      chart, an unreadable chart, or no matching row skips the check.
 *
 *  10. A phase Start is not later than the first commit of that phase's
 *      artifacts, with a one-minute margin (0000576). The commit counts only
 *      after the one that added the log. A commit that reaches the branch
 *      through a merge never counts, and a merge commit never counts either.
 *      Without git or an artifact, it skips.
 *
 *  11. Three or more units do not share one RED or GREEN time (0000617). The
 *      finding names each unit and its line numbers.
 *
 *  12. A RED line is not timed before the In progress line of its unit (0000617).
 *
 *  13. A Complete: P<n> line is not timed before the first commit of that
 *      phase's artefacts. P4 uses plan/changelog (0000617). As in check 10, a
 *      commit that arrives through a merge never counts, and neither does a
 *      merge commit (0000746).
 *
 *  14. A "RED: {unit}" line is not followed by a no-failure note (0000842). The
 *      note is a later line in the same phase block that says "no executable
 *      check" or "no check failed", in any case. The scan ends at the next
 *      marker line (RED, GREEN, Done, In progress, Skipped, Complete) or heading.
 *      The finding names the unit. A unit with no check that can fail logs
 *      "Skipped: RED {unit} ({reason})" and no RED line.
 *
 *  15. A "Run mode:" or "Run speed:" line in plan/current/build-log.md has its
 *      run file, plan/.run-mode or plan/.run-speed (0000790). A log elsewhere skips it.
 *
 *  16. A "Suite run:" line reads "Suite run: {baseline | P3} ended
 *      ({ISO-8601 timestamp}, {minutes} minutes)" (0000685).
 *
 * Every finding names the phase, the unit, or the line. Exit codes: 0 = clean,
 * 1 = findings or an unreadable log, 2 = unit mode with no unit name.
 */

import { execFileSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import { dirname, basename, join } from "node:path";
import { checkRecord } from "./postmortem-check.mjs";
import { parseChart } from "./initiative-chart.mjs";
import { rowsForStep } from "./decision-rows.mjs";

const unitMode = process.argv[2] === "--unit";
const unit = unitMode ? process.argv[3] : null;
if (unitMode && !unit) {
  console.error("build-log-check: --unit needs a unit name");
  process.exit(2);
}
const file = process.argv[unitMode ? 4 : 2] ?? join(process.cwd(), "plan", "current", "build-log.md");
const findings = [];

let text;
try {
  text = readFileSync(file, "utf-8");
} catch {
  console.error("build-log-check: cannot read the build log");
  process.exit(1);
}

/** Prints the findings, or the clean line, and exits. */
function report(list, cleanLine) {
  if (list.length === 0) {
    console.log(cleanLine);
    process.exit(0);
  }
  console.log(`build-log-check: ${list.length} finding(s)`);
  for (const f of list) console.log(`  ✖ ${f}`);
  process.exit(1);
}

if (unitMode) {
  const { found, done } = checkUnits(text);
  const own = [...found].filter(([, name]) => name === unit).map(([msg]) => msg);
  if (!done.has(unit)) own.push(`Unit ${unit}: no "Done:" line`);
  report(own, "build-log-check: unit clean");
}

const ISO = /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(:\d{2})?Z$/;

/** Value of a "| Field | `value` |" row, with backticks removed. Null if absent. */
function field(body, name) {
  const m = new RegExp(`^\\|\\s*${name}\\s*\\|(.*)\\|\\s*$`, "im").exec(body);
  return m ? m[1].replace(/`/g, "").trim() : null;
}

/** A value that holds nothing: empty, or a template placeholder. */
const blank = (v) => v === null || v === "" || v.includes("{{");

const heads = [...text.matchAll(/^### P([0-4]):.*$/gm)];
const blocks = new Map();
heads.forEach((h, i) => {
  const rest = text.slice(h.index + h[0].length);
  const end = rest.search(/^(###? |---\s*$)/m);
  blocks.set(Number(h[1]), end === -1 ? rest : rest.slice(0, end));
});
const skipped = new Set(
  [...text.matchAll(/^\s*(?:[-*]\s*)?Skipped:\s*P([0-4])\b/gm)].map((m) => Number(m[1])),
);

for (let n = 0; n <= 4; n++) {
  const body = blocks.get(n);
  if (body === undefined) {
    if (!skipped.has(n)) findings.push(`P${n}: no phase block and no "Skipped: P${n}" line`);
    continue;
  }
  const start = field(body, "Start");
  const end = field(body, "End");
  const wall = field(body, "Wall clock");
  let readable = true;
  if (blank(start)) { findings.push(`P${n}: Start is blank`); readable = false; }
  else if (!ISO.test(start)) { findings.push(`P${n}: Start is not an ISO-8601 UTC time`); readable = false; }
  if (blank(end)) { findings.push(`P${n}: End is blank`); readable = false; }
  else if (!ISO.test(end)) { findings.push(`P${n}: End is not an ISO-8601 UTC time`); readable = false; }
  if (blank(wall)) { findings.push(`P${n}: Wall clock is blank`); continue; }
  if (!/^\d+$/.test(wall)) { findings.push(`P${n}: Wall clock is not a whole number of minutes`); continue; }
  if (readable) {
    const span = (Date.parse(end) - Date.parse(start)) / 60000;
    if (span < 0) findings.push(`P${n}: End is before Start`);
    else if (Math.abs(Number(wall) - span) > 1) {
      findings.push(`P${n}: Wall clock ${wall} differs by more than one minute from the ${span.toFixed(1)} minutes between Start and End`);
    }
  }
}

// Check 5: a closed block holds a Complete line.
for (const [n, body] of blocks) {
  const end = field(body, "End");
  const closed = end !== null && ISO.test(end);
  if (closed && !skipped.has(n) && !new RegExp(`^\\s*(?:[-*]\\s*)?Complete:\\s*P${n}\\b`, "m").test(body)) {
    findings.push(`P${n}: End is filled and the block has no "Complete: P${n}" line`);
  }
}

// Check 6: no logged time is later than the commit that adds its line.
/** Committer time in ms for each line of the file, or null when git can't say. */
function commitTimes(path) {
  try {
    const out = execFileSync("git", ["blame", "--porcelain", "--", basename(path)], {
      cwd: dirname(path), encoding: "utf-8", stdio: ["ignore", "pipe", "ignore"], maxBuffer: 64 * 1024 * 1024,
    });
    const times = new Map(); // sha -> ms
    const lines = [];        // final line index -> ms
    let sha = null, finalLine = 0;
    for (const row of out.split("\n")) {
      const head = /^([0-9a-f]{40}) \d+ (\d+)/.exec(row);
      if (head) { sha = head[1]; finalLine = Number(head[2]); continue; }
      const ct = /^committer-time (\d+)$/.exec(row);
      if (ct) times.set(sha, Number(ct[1]) * 1000);
      // An all-zero sha marks an uncommitted line, which the clock judges.
      if (row.startsWith("\t")) lines[finalLine - 1] = /^0+$/.test(sha) ? undefined : times.get(sha);
    }
    return lines;
  } catch {
    return null;
  }
}
{
  const MARGIN = 5000;
  const now = Date.now();
  const lineTimes = commitTimes(file);
  const rows = text.split("\n");
  let phase = null;
  rows.forEach((row, i) => {
    const h = /^### P([0-4]):/.exec(row);
    if (h) phase = Number(h[1]);
    const committed = lineTimes?.[i];
    const base = committed ?? now;
    const source = committed === undefined ? "the clock" : "the commit that adds it";
    for (const m of row.matchAll(/\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(?::\d{2})?Z/g)) {
      const t = Date.parse(m[0].length === 17 ? m[0].replace("Z", ":00Z") : m[0]);
      if (Number.isNaN(t) || t <= base + MARGIN) continue;
      const at = new Date(base).toISOString().replace(/\.\d{3}Z$/, "Z");
      findings.push(`${phase === null ? "Header" : `P${phase}`}: time ${m[0]} on line ${i + 1} is later than ${source} (${at})`);
    }
  });
}

// Check 7: RED before GREEN for each unit, and both markers for an inline Done.
/** The check 7 findings as a message -> unit map, and the units with a "Done:" line. */
function checkUnits(log) {
  const red = new Set(), green = new Set(), done = new Set();
  const found = new Map();
  const flag = (name, msg) => found.set(msg, name);
  const marker = (row, word) => {
    const m = new RegExp(`^\\s*(?:[-*]\\s*)?${word}:\\s*(.+?)\\s+\\(`).exec(row);
    return m ? m[1] : null;
  };
  let fence = null;
  for (const row of log.split("\n")) {
    const f = /^\s*(```|~~~)/.exec(row);
    if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; continue; }
    if (fence !== null) continue;
    const r = marker(row, "RED") ?? /^\s*(?:[-*]\s*)?Skipped: RED\s+(.+?)\s+\(/.exec(row)?.[1] ?? null;
    if (r !== null) { red.add(r); continue; }
    const g = marker(row, "GREEN");
    if (g !== null) {
      if (!red.has(g)) flag(g, `Unit ${g}: "GREEN: ${g}" has no earlier "RED: ${g}" line`);
      green.add(g);
      continue;
    }
    const d = /^\s*(?:[-*]\s*)?Done:\s*(.+?)\s+\(([^)]*)\)/.exec(row);
    const fields = d ? d[2].split(",").map((x) => x.trim()) : [];
    const std = fields.slice(0, 3);
    if (d) done.add(d[1]);
    if (d && std.includes("inline") && fields[1] !== "inline") {
      flag(d[1], `Unit ${d[1]}: "Done:" line has inline in field ${fields.indexOf("inline") + 1}, but the tier field is second`);
    }
    if (d && std.includes("docs") && fields[0] !== "docs") {
      flag(d[1], `Unit ${d[1]}: "Done:" line has docs in field ${fields.indexOf("docs") + 1}, but the class field is first`);
    }
    if (d && (std.includes("inline") || std.includes("docs"))) {
      if (!red.has(d[1])) flag(d[1], `Unit ${d[1]}: inline "Done:" line has no "RED: ${d[1]}" line`);
      if (!green.has(d[1])) flag(d[1], `Unit ${d[1]}: inline "Done:" line has no "GREEN: ${d[1]}" line`);
    }
  }
  return { found, done };
}
findings.push(...checkUnits(text).found.keys());

// Check 14: a RED line has no no-failure note after it (0000842).
// The scan covers the lines after a RED line, up to the next marker line or heading.
// Lines inside a code fence are examples and never count.
{
  const NOTE = /no executable check|no check failed/i;
  const MARKER = /^\s*(?:[-*]\s*)?(?:RED|GREEN|Done|In progress|Skipped|Complete):/;
  const rows = text.split("\n");
  let fence = null;
  let open = null; // unit of the RED line the scan follows
  const flagged = new Set();
  rows.forEach((row, i) => {
    const f = /^\s*(```|~~~)/.exec(row);
    if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; return; }
    if (fence !== null) return;
    if (/^(###? |---\s*$)/.test(row)) { open = null; return; }
    const m = /^\s*(?:[-*]\s*)?RED:\s*(.+?)\s+\(/.exec(row);
    if (m) { open = m[1]; return; }
    if (MARKER.test(row)) { open = null; return; }
    if (open !== null && NOTE.test(row) && !flagged.has(open)) {
      flagged.add(open);
      findings.push(`Unit ${open}: "RED: ${open}" is followed by a no-failure note on line ${i + 1}. Log "Skipped: RED ${open} ({reason})" instead`);
    }
  });
}

// Check 11: three or more units must not share one RED or GREEN time (0000617).
// Lines inside a code fence are examples and never count.
{
  const byTime = new Map(); // time -> Map(unit -> line numbers)
  let fence = null;
  text.split("\n").forEach((row, i) => {
    const f = /^\s*(```|~~~)/.exec(row);
    if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; return; }
    if (fence !== null) return;
    const m = /^\s*(?:[-*]\s*)?(?:RED|GREEN):\s*(.+?)\s+\(([^)]*)\)/.exec(row);
    const time = m && /\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(?::\d{2})?Z/.exec(m[2]);
    if (!time) return;
    if (!byTime.has(time[0])) byTime.set(time[0], new Map());
    const units = byTime.get(time[0]);
    units.set(m[1], [...(units.get(m[1]) ?? []), i + 1]);
  });
  for (const [time, units] of byTime) {
    if (units.size < 3) continue;
    const named = [...units].map(([unit, lines]) => `${unit} (line ${lines.join(", ")})`).join(", ");
    findings.push(`Batched markers: ${units.size} units share the time ${time}: ${named}`);
  }
}

// Check 12: a RED line is not timed before the In progress line of its unit (0000617).
// A unit with no In progress line has no finding.
{
  const ISO_TIME = /\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(?::\d{2})?Z/;
  const ms = (s) => Date.parse(s.length === 17 ? s.replace("Z", ":00Z") : s);
  const started = new Map(); // unit -> ms of its In progress line
  let fence = null;
  text.split("\n").forEach((row, i) => {
    const f = /^\s*(```|~~~)/.exec(row);
    if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; return; }
    if (fence !== null) return;
    const m = /^\s*(?:[-*]\s*)?(In progress|RED):\s*(.+?)\s+\(([^)]*)\)/.exec(row);
    const time = m && ISO_TIME.exec(m[3]);
    if (!time) return;
    if (m[1] === "In progress") { if (!started.has(m[2])) started.set(m[2], ms(time[0])); return; }
    if (started.has(m[2]) && ms(time[0]) < started.get(m[2])) {
      findings.push(`Backdated RED: ${m[2]} (line ${i + 1}) is timed ${time[0]}, before its In progress line`);
    }
  });
}

// Check 8: every stop and every rework has a postmortem (0000392).
{
  const lineRe = (word) => new RegExp(`^\\s*(?:[-*]\\s*)?${word}:(.*)$`, "gm");
  const resolved = [...text.matchAll(lineRe("Resolved"))].length;
  const reworks = [...text.matchAll(lineRe("Rework"))].map((m) => m[1]);
  const reworkReqs = new Set(reworks.flatMap((r) => r.match(/REQ-\d+/g) ?? []).slice(0, 1000));
  const bareReworks = reworks.filter((r) => !/REQ-\d+/.test(r)).length;
  const records = [...text.matchAll(lineRe("Postmortem"))].map((m) => m[1].trim());
  const covered = new Set();
  let stopLines = 0;
  for (const rec of records) {
    const reqs = rec.match(/REQ-\d+/g) ?? [];
    if (reqs.length) reqs.forEach((r) => covered.add(r)); else stopLines++;
    const path = rec.split(/\s+/)[0];
    if (!existsSync(path)) { findings.push(`Postmortem: record ${path} does not exist`); continue; }
    for (const f of checkRecord(readFileSync(path, "utf-8"))) findings.push(`Postmortem: ${path}: ${f}`);
  }
  const needStops = resolved + bareReworks;
  if (stopLines < needStops) {
    findings.push(`Postmortem: ${needStops} stop or rework line(s) need a "Postmortem:" line and ${stopLines} found`);
  }
  for (const r of [...reworkReqs].sort()) {
    if (!covered.has(r)) findings.push(`Postmortem: ${r} has a "Rework:" line and no "Postmortem:" line that names it`);
  }
}

// Check 8b: a planned pin update needs no postmortem when the plan names the suite (0000629).
{
  const planPath = join(dirname(file), "execution-plan.md");
  const planText = existsSync(planPath) ? readFileSync(planPath, "utf-8") : "";
  for (const m of text.matchAll(/^\s*(?:[-*]\s*)?Pin update:\s*([^\s:]+)/gm)) {
    if (!planText.includes(m[1])) {
      findings.push(`Pin update: ${m[1]} is not named in the plan (execution-plan.md)`);
    }
  }
}

// Check 9: every Decisions row that names this step has a log line (0000487).
{
  const featureId = field(text, "Feature ID");
  const root = dirname(dirname(dirname(file)));
  const chartPath = join(root, "plan", "current-initiative", "initiative.md");
  if (featureId && existsSync(chartPath)) {
    try {
      const chartText = readFileSync(chartPath, "utf-8");
      const row = parseChart(chartText).steps.find((s) => s.featureId === featureId);
      if (row) {
        const logged = (fork) =>
          text.split("\n").some((line) => {
            const body = line.replace(/^\s*(?:[-*]\s*)?/, "");
            return ["Decision applied (initiative chart):", "Decision not applicable (initiative chart):"].some(
              (prefix) => body.startsWith(prefix) && body.slice(prefix.length).trim().startsWith(fork),
            );
          });
        for (const r of rowsForStep(chartText, row.step)) {
          if (!logged(r.fork)) findings.push(`Decisions: step ${row.step} has no log line for the row "${r.fork}"`);
        }
      }
    } catch {
      // An unreadable chart skips the check.
    }
  }
}

// Shared by checks 10 and 13.
/** Artefact paths of P1 to P3. P2 counts any path outside plan/ and docs/. */
const ARTEFACT_PATHS = {
  1: ["requirements", "scope.md", "execution-plan.md", "risk-register.md", "story-map.md", "domain-glossary.md"]
    .map((p) => `:(top)plan/current/${p}`),
  2: [":(top)", ":(top,exclude)plan", ":(top,exclude)docs"],
  3: ["verification-report.md", "security-report.md", "acceptance-evidence.md"].map((p) => `:(top)plan/current/${p}`),
};

/** Trimmed output of a git command. Throws when git fails. */
const git = (cwd, args) =>
  execFileSync("git", args, { cwd, encoding: "utf-8", stdio: ["ignore", "pipe", "ignore"] }).trim();

/**
 * Null when no commit added the log at `path`. Otherwise a function of `paths`
 * that gives the committer time in ms of the first commit after that one that
 * touches them, on the first-parent line without merges, or null when there is
 * none. Both the lookup and the function throw when git fails.
 */
function ownCommitLookup(path) {
  const dir = dirname(path);
  const added = git(dir, ["log", "--diff-filter=A", "--format=%H", "-1", "--", basename(path)]);
  if (!added) return null;
  return (paths) => {
    const first = git(dir, ["log", "--first-parent", "--no-merges", "--reverse", "--format=%ct", `${added}..HEAD`, "--", ...paths]).split("\n")[0];
    return first ? Number(first) * 1000 : null;
  };
}

// Check 10: a phase Start is not later than the first commit of its artifacts (0000576).
// The first artifact commit is the oldest commit after the one that added the log
// that touches the phase's artifact paths, on the first-parent line without merges.
// A phase with no such commit, a skipped phase, and a log outside git are skipped.
{
  const PHASE_PATHS = { ...ARTEFACT_PATHS, 4: [":(top)plan/current/build-report.md"] };
  try {
    const firstOwnCommitMs = ownCommitLookup(file);
    if (firstOwnCommitMs) {
      for (const [n, paths] of Object.entries(PHASE_PATHS)) {
        const body = blocks.get(Number(n));
        if (body === undefined || skipped.has(Number(n))) continue;
        const start = field(body, "Start");
        if (blank(start) || !ISO.test(start)) continue;
        const firstMs = firstOwnCommitMs(paths);
        if (firstMs === null) continue;
        const startMs = Date.parse(start.length === 17 ? start.replace("Z", ":00Z") : start);
        if (startMs > firstMs + 60000) {
          findings.push(`P${n}: Start ${start} is later than the first artifact commit at ${new Date(firstMs).toISOString().replace(".000", "")}`);
        }
      }
    }
  } catch {
    // A log outside git, or a git failure, skips the check.
  }
}

// Check 13: a Complete: P<n> line is not timed before the first commit of that
// phase's artefacts (0000617). P1 to P3 use the paths of check 10. P4 uses the
// changelog, because ship writes it before this check and writes the archive after.
// The range is the first-parent line without merges, as in check 10 (0000746).
// A phase with no such commit, a log outside git, and a git failure are skipped.
{
  const COMPLETE_PATHS = { ...ARTEFACT_PATHS, 4: [":(top)plan/changelog"] };
  try {
    const firstOwnCommitMs = ownCommitLookup(file);
    if (firstOwnCommitMs) {
      const first = {};
      let fence = null;
      text.split("\n").forEach((row, i) => {
        const f = /^\s*(```|~~~)/.exec(row);
        if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; return; }
        if (fence !== null) return;
        const m = /^\s*(?:[-*]\s*)?Complete:\s*P([1-4])\b[^\n]*?(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(?::\d{2})?Z)/.exec(row);
        if (!m) return;
        const n = Number(m[1]);
        if (!(n in first)) {
          first[n] = firstOwnCommitMs(COMPLETE_PATHS[n]);
        }
        const firstMs = first[n];
        if (firstMs === null) return;
        const doneMs = Date.parse(m[2].length === 17 ? m[2].replace("Z", ":00Z") : m[2]);
        if (doneMs + 60000 < firstMs) {
          findings.push(`Early Complete: P${n} (line ${i + 1}) is timed ${m[2]}, before the first artefact commit at ${new Date(firstMs).toISOString().replace(".000", "")}`);
        }
      });
    }
  } catch {
    // A log outside git, or a git failure, skips the check.
  }
}

// Check 15: a "Run mode:" or "Run speed:" line needs its run file (0000790).
// It applies only to a log at {root}/plan/current/build-log.md. A log elsewhere skips it.
// Lines inside a code fence are examples and never count.
// Check 16: a "Suite run:" line has the form
// "Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)" (0000685).
{
  const planDir = dirname(dirname(file));
  const atCurrent = basename(file) === "build-log.md" && basename(dirname(file)) === "current" && basename(planDir) === "plan";
  const RUN_FILES = [
    ["Run mode:", ".run-mode"],
    ["Run speed:", ".run-speed"],
  ];
  const SUITE = /^Suite run: (baseline|P3) ended \(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}(:\d{2})?Z, \d+ minutes\)\s*$/;
  let fence = null;
  const missing = new Set();
  text.split("\n").forEach((row, i) => {
    const f = /^\s*(```|~~~)/.exec(row);
    if (f) { fence = fence === null ? f[1] : fence === f[1] ? null : fence; return; }
    if (fence !== null) return;
    const line = row.replace(/^\s*(?:[-*]\s*)?/, "");
    if (atCurrent) {
      for (const [label, name] of RUN_FILES) {
        if (line.startsWith(label) && !missing.has(name) && !existsSync(join(planDir, name))) {
          missing.add(name);
          findings.push(`Run file missing: line ${i + 1} holds "${label}" and plan/${name} does not exist`);
        }
      }
    }
    if (line.startsWith("Suite run:") && !SUITE.test(line)) {
      findings.push(`Suite run line ${i + 1} is malformed: "${line}". Use "Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)"`);
    }
  });
}

const total = field(text, "Total wall clock");
if (blank(total) || /^not recorded$/i.test(total)) {
  findings.push(`Total wall clock: blank or "not recorded"`);
}

report(findings, "build-log-check: clean");
