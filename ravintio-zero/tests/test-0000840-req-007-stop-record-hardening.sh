#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, req-007: the stop record cannot lose a stop
# (findings S-001, S-003, S-005, and S-006 of 0000798).
#
# Most checks load step-stops.mjs in a node process and read what it returns. One check runs the
# driver with a stub claude that adds a Blocked: line to the build log. Nothing reaches the network.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN \
  RAVINTIO_STEP_SANDBOX

STOPS="$SCRIPT_DIR/../scripts/step-stops.mjs"
DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t840r7.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT
export GIT_CEILING_DIRECTORIES="$WORK"
export RAVINTIO_GH_BIN=false

# probe <name>. Runs one probe from the script below and prints its output lines.
PROBE="$WORK/probe.mjs"
cat > "$PROBE" <<'PROBE_EOF'
import { mkdirSync, writeFileSync, rmSync, readFileSync, existsSync } from 'node:fs';
import { join } from 'node:path';
import { pathToFileURL } from 'node:url';
const [modulePath, name, dir] = process.argv.slice(2);
const m = await import(pathToFileURL(modulePath).href);
const STOP = '- Blocked: step 1 cannot go on';
const logFile = join(dir, 'plan/current/build-log.md');
const writeLog = (text) => {
  mkdirSync(join(dir, 'plan/current'), { recursive: true });
  writeFileSync(logFile, text);
};
const recordFile = join(dir, 'plan/.initiative-logs/step-1.stop.json');
const warnings = [];
const open = () => m.openStopRecord(dir, '1', '0000051-a', (w) => warnings.push(w));

if (name === 'folder') {
  mkdirSync(recordFile, { recursive: true });
  writeLog(`${STOP}\n`);
  const s = open();
  let thrown = 'no';
  try {
    s.observe(dir, 0);
    s.observe(dir, 0);
  } catch {
    thrown = 'yes';
  }
  console.log(`thrown=${thrown}`);
  console.log(`line=${s.line()}`);
  console.log(`warnings=${warnings.length}`);
  console.log(`warning=${warnings[0]}`);
}
if (name === 'cleanup') {
  // A folder with a file in it sits at the temp path, so the cleanup remove fails.
  mkdirSync(join(recordFile + `.${process.pid}.tmp`), { recursive: true });
  writeFileSync(join(recordFile + `.${process.pid}.tmp`, 'x'), 'x');
  writeLog(`${STOP}\n`);
  const s = open();
  let thrown = 'no';
  try {
    s.observe(dir, 0);
  } catch {
    thrown = 'yes';
  }
  console.log(`thrown=${thrown}`);
  console.log(`line=${s.line()}`);
  console.log(`warnings=${warnings.length}`);
}
if (name === 'malformed') {
  mkdirSync(join(dir, 'plan/.initiative-logs'), { recursive: true });
  writeFileSync(recordFile, '{not json');
  writeLog(`${STOP}\n`);
  const s = open();
  s.observe(dir, 0);
  console.log(`line=${s.line()}`);
  console.log(`saved=${JSON.parse(readFileSync(recordFile, 'utf8')).line}`);
}
if (name === 'deleted') {
  writeLog(`${STOP}\n`);
  const s = open();
  s.observe(dir, 0);
  rmSync(recordFile);
  writeLog('- Finding: the step rewrote the line\n');
  s.observe(dir, 0);
  console.log(`line=${s.line()}`);
  console.log(`saved=${existsSync(recordFile)}`);
}
if (name === 'linear') {
  const lines = Array.from({ length: 20000 }, () => '<!-- an unclosed template comment');
  const text = `${lines.join('\n')}\n- Finding: after\n`;
  const t0 = Date.now();
  const out = m.logLines(text);
  console.log(`ms=${Date.now() - t0}`);
  console.log(`kept=${out.filter((l) => l.startsWith('<!--')).length}`);
  const closed = m.logLines('<!-- one\nline -->\n- Finding: x\n<!-- two --> \n- Finding: y\n');
  console.log(`closed=${JSON.stringify(closed)}`);
  const tail = m.logLines('# Log\n## Summary\n\n| a | b |\n|---|---|\n- Resolved: z\n');
  console.log(`summary=${JSON.stringify(tail)}`);
}
if (name === 'tail') {
  const filler = 'x'.repeat(99);
  const big = `${Array.from({ length: 52429 }, () => filler).join('\n')}\n${STOP}\n`;
  writeLog(big);
  console.log(`size=${Buffer.byteLength(big)}`);
  const text = m.readLog(logFile);
  console.log(`read=${Buffer.byteLength(text)}`);
  console.log(`cap=${m.MAX_LOG}`);
  const s = open();
  s.observe(dir, 0);
  console.log(`line=${s.line()}`);
}
PROBE_EOF

# probe <name>. Runs one probe in a fresh folder. Sets P to the output.
probe() {
  local d="$WORK/p-$1"
  mkdir -p "$d"
  P="$(node "$PROBE" "$STOPS" "$1" "$d" 2>&1)"
}
field() { printf '%s\n' "$P" | sed -n "s/^$1=//p" | head -1; }

echo ""
echo "=== req-007 AC-1: a failed save warns once and keeps the stop (S-001, S-003) ==="
probe folder
assert_equals "no" "$(field thrown)" "folder at the record path: observe throws nothing"
assert_equals "- Blocked: step 1 cannot go on" "$(field line)" "folder at the record path: the stop stays in memory"
assert_equals "1" "$(field warnings)" "folder at the record path: two observes give one warning"
assert_equals "I-C Run: warning: could not save the stop record for step 1" "$(field warning)" "folder at the record path: the warning names the step"

probe cleanup
assert_equals "no" "$(field thrown)" "a cleanup that fails: observe throws nothing"
assert_equals "- Blocked: step 1 cannot go on" "$(field line)" "a cleanup that fails: the stop stays in memory"
assert_equals "1" "$(field warnings)" "a cleanup that fails: one warning"

echo ""
echo "=== req-007 S-003: a malformed or deleted record keeps the stop ==="
probe malformed
assert_equals "- Blocked: step 1 cannot go on" "$(field line)" "malformed record: the stop comes from the build log"
assert_equals "- Blocked: step 1 cannot go on" "$(field saved)" "malformed record: the driver rewrites it"
probe deleted
assert_equals "- Blocked: step 1 cannot go on" "$(field line)" "deleted record: the stop stays after the log rewrite"
assert_equals "true" "$(field saved)" "deleted record: the driver writes it again"

echo ""
echo "=== req-007 AC-1: the driver prints one warning line ==="
mkdir -p "$WORK/bin"
cat > "$WORK/bin/claude" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "- Blocked: step 1 cannot go on" >> plan/current/build-log.md
printf '{"type":"result","subtype":"success","result":"Done."}\n'
exit 0
STUB
chmod +x "$WORK/bin/claude"
D="$WORK/drv/root"
mkdir -p "$D/plan/current-initiative" "$D/plan/current" "$D/plan/.initiative-logs/step-1.stop.json"
cat > "$D/plan/current-initiative/initiative.md" <<EOF2
---
title: "Initiative: demo"
summary: "Two steps."
status: active
---
# Initiative: demo

goal: demo
branch: initiative/0000050-demo
status: active
position: 1

| Step | Feature id | Backlog entries | Bump | Version | Status |
|------|------------|-----------------|------|---------|--------|
| 1 | 0000051-a | 0000011 | minor | | pending |
| 2 | 0000052-b | 0000012 | minor | | pending |
EOF2
: > "$D/plan/current/build-log.md"
OUT="$(cd "$D" && PATH="$WORK/bin:$PATH" RAVINTIO_TEMP_PATH_LIMIT=4096 node "$DRIVER" --root "$D" 2>&1)"
CODE=$?
assert_equals "1" "$CODE" "driver: exits 1 on the stop"
assert_contains "I-C Run: Blocked: step 1 stopped. - Blocked: step 1 cannot go on" "$OUT" "driver: still stops on the build log line"
assert_equals "1" "$(printf '%s\n' "$OUT" | grep -c 'I-C Run: warning: could not save the stop record for step 1')" "driver: prints one warning line"

echo ""
echo "=== req-007 AC-2: many unclosed comments read in linear time (S-005) ==="
probe linear
MS="$(field ms)"
assert_equals "yes" "$([ -n "$MS" ] && [ "$MS" -lt 1000 ] && echo yes || echo no)" "20,000 unclosed comment lines finish in under 1000 ms ($MS ms)"
assert_equals "20000" "$(field kept)" "unclosed comment lines stay in the text"
assert_equals '["","- Finding: x","","- Finding: y",""]' "$(field closed)" "closed comments, also over two lines, drop out"
assert_equals '["# Log","- Resolved: z",""]' "$(field summary)" "the Summary heading and its table drop out"

echo ""
echo "=== req-007 AC-3: a large log reads from its tail (S-006) ==="
probe tail
assert_equals "yes" "$([ "$(field read)" -le 2097152 ] && echo yes || echo no)" "reads at most 2 MB of a 5 MB log ($(field read) of $(field size) bytes)"
assert_equals "2097152" "$(field cap)" "the cap is 2 MB"
assert_equals "- Blocked: step 1 cannot go on" "$(field line)" "the open stop in the last line stays live"
assert_contains "2 MB" "$(grep '^//' "$STOPS")" "the step-stops.mjs header states the 2 MB cap"

print_summary
