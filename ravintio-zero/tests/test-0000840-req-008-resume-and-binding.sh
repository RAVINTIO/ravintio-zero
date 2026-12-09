#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, req-008: resumes need a recorded stop
# (findings S-002 and S-004 of 0000798, ADR 0395).
#
# A stub claude on PATH adds a Resolved: line to the step build log in every session and ends its
# turn without merging. The suite checks that only a stop record at the start of a session earns an
# uncounted resume, in the serial and the concurrent driver. It also checks that a record binds to
# the build log it came from. Nothing reaches the network.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN \
  RAVINTIO_STEP_SANDBOX

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
STOPS="$SCRIPT_DIR/../scripts/step-stops.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t840r8.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT
export GIT_CEILING_DIRECTORIES="$WORK"
export RAVINTIO_GH_BIN=false
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

mkdir -p "$WORK/bin"
_write_stubs
cat > "$WORK/bin/claude" <<'STUB'
#!/usr/bin/env bash
# Stub claude. Every session adds a Resolved: line above the divider and ends without merging.
d="$STUB_DIR"
printf '%s\n' "$*" >> "$d/claude.log"
k="$(wc -l < "$d/claude.log" | tr -d ' ')"
printf '{"type":"system","subtype":"init","session_id":"sess-abc12345"}\n'
node -e '
  const fs = require("fs");
  const file = "plan/current/build-log.md";
  const lines = fs.readFileSync(file, "utf8").split("\n");
  lines.splice(lines.indexOf("---", 4), 0, "- Resolved: the human answered");
  fs.writeFileSync(file, lines.join("\n"));
'
[ "$k" -lt 20 ] || exit 9
exit 0
STUB
chmod +x "$WORK/bin/claude"

seed_log() {
  cat > "$1" <<'EOF2'
---
title: "Build Log - demo"
---
# Build Log - demo

## Phase Log

- In progress: req-001

---

## Summary

| Field | Value |
|-------|-------|
| Phases | `1` |
EOF2
}

make_serial() {
  local d="$WORK/$1/root"
  mkdir -p "$WORK/$1/stub" "$d/plan/current-initiative" "$d/plan/current"
  cat > "$d/plan/current-initiative/initiative.md" <<EOF2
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
  seed_log "$d/plan/current/build-log.md"
  printf '%s' "$d"
}

make_concurrent() {
  local r
  r="$(make_repo "$1" 1 '1||')"
  seed_log "$r/plan/current/build-log.md"
  git -C "$r" commit -q -am "seed the build log"
  git -C "$r" push -q origin "$BRANCH_NAME"
  git -C "$r" fetch -q origin
  printf '%s' "$r"
}

run_serial() {
  OUT="$(cd "$1" && PATH="$WORK/bin:$PATH" RAVINTIO_TEMP_PATH_LIMIT=4096 \
    STUB_DIR="$(dirname "$1")/stub" node "$DRIVER" --root "$1" 2>&1)"
  CODE=$?
}
run_concurrent() { run_sched "$1"; }

# seed_record <root> <feature id>. Writes a stop record that holds a stop.
seed_record() {
  mkdir -p "$1/plan/.initiative-logs"
  chmod 700 "$1/plan/.initiative-logs"
  printf '{"featureId":"%s","line":"- Blocked: an earlier question","resolved":0}\n' "$2" > "$1/plan/.initiative-logs/step-1.stop.json"
  chmod 600 "$1/plan/.initiative-logs/step-1.stop.json"
}

sessions() { wc -l < "$(dirname "$1")/stub/claude.log" | tr -d ' '; }
uncounted_lines() { printf '%s\n' "$OUT" | grep -c 'this resume is not counted'; }
counted_lines() { printf '%s\n' "$OUT" | grep -c 'Resuming: step 1 .*, resume [0-9] of 2'; }

for path in serial concurrent; do
  if [ "$path" = serial ]; then FEATURE=0000051-a; else FEATURE=0000051-s1; fi

  echo ""
  echo "=== req-008 AC-1: no record, no free resume ($path) ==="
  R="$("make_$path" "$path-1")"
  "run_$path" "$R"
  assert_equals "1" "$CODE" "AC-1 ($path): driver exits 1"
  assert_equals "3" "$(sessions "$R")" "AC-1 ($path): a step runs 3 sessions and no more"
  assert_equals "0" "$(uncounted_lines)" "AC-1 ($path): no resume is free"
  assert_equals "2" "$(counted_lines)" "AC-1 ($path): both resumes count"

  echo ""
  echo "=== req-008 AC-2: a record at the start earns one free resume ($path) ==="
  R="$("make_$path" "$path-2")"
  seed_record "$R" "$FEATURE"
  "run_$path" "$R"
  assert_equals "1" "$CODE" "AC-2 ($path): driver exits 1"
  assert_equals "4" "$(sessions "$R")" "AC-2 ($path): one free session and 3 counted sessions"
  assert_equals "1" "$(uncounted_lines)" "AC-2 ($path): the first resume is free"
  assert_equals "2" "$(counted_lines)" "AC-2 ($path): later resumes count"
done

echo ""
echo "=== req-008 AC-3 and S-004: a record binds to its build log ==="
# probe <name>. Runs one probe in a fresh folder. Sets P to the output.
PROBE="$WORK/probe.mjs"
cat > "$PROBE" <<'PROBE_EOF'
import { mkdirSync, writeFileSync, rmSync, readFileSync } from 'node:fs';
import { join } from 'node:path';
import { pathToFileURL } from 'node:url';
const [modulePath, name, dir] = process.argv.slice(2);
const m = await import(pathToFileURL(modulePath).href);
const recordFile = join(dir, 'plan/.initiative-logs/step-1.stop.json');
const live = join(dir, 'plan/current/build-log.md');
const folder = join(dir, 'plan/_archive/0000051-a-2026-12-01');
const pause = () => new Promise((r) => setTimeout(r, 100));
const STOP = '- Blocked: the newer attempt asks';
if (name === 'older') {
  // The archived log of an older attempt is created first, so it is older than the live log.
  mkdirSync(folder, { recursive: true });
  writeFileSync(join(folder, 'build-log.md'), '- Blocked: the old attempt asked\n- Resolved: the old answer\n');
  await pause();
  mkdirSync(join(dir, 'plan/current'), { recursive: true });
  writeFileSync(live, `${STOP}\n`);
  const s = m.openStopRecord(dir, '1', '0000051-a');
  s.observe(dir, 0);
  console.log(`logTime=${typeof JSON.parse(readFileSync(recordFile, 'utf8')).logTime}`);
  rmSync(live);
  s.observe(dir, 0);
  console.log(`line=${s.line()}`);
  const again = m.openStopRecord(dir, '1', '0000051-a');
  again.observe(dir, 0);
  console.log(`reopened=${again.line()}`);
}
if (name === 'same') {
  // The same log moves to the archive and gains a Resolved: line, so the record clears.
  mkdirSync(join(dir, 'plan/current'), { recursive: true });
  writeFileSync(live, `${STOP}\n`);
  const s = m.openStopRecord(dir, '1', '0000051-a');
  s.observe(dir, 0);
  mkdirSync(folder, { recursive: true });
  (await import('node:fs')).renameSync(live, join(folder, 'build-log.md'));
  writeFileSync(join(folder, 'build-log.md'), `${STOP}\n- Resolved: the answer\n`);
  s.observe(dir, 0);
  console.log(`line=${s.line()}`);
}
if (name === 'old-record') {
  // A record from an older driver has no logTime. It still loads and holds its stop.
  mkdirSync(join(dir, 'plan/.initiative-logs'), { recursive: true });
  writeFileSync(recordFile, '{"featureId":"0000051-a","line":"- Blocked: kept","resolved":0}\n');
  const s = m.openStopRecord(dir, '1', '0000051-a');
  console.log(`line=${s.line()}`);
}
PROBE_EOF
probe() {
  local d="$WORK/p-$1"
  mkdir -p "$d"
  P="$(node "$PROBE" "$STOPS" "$1" "$d" 2>&1)"
}
field() { printf '%s\n' "$P" | sed -n "s/^$1=//p" | head -1; }

probe older
assert_equals "number" "$(field logTime)" "the record stores the creation time of its log"
assert_equals "- Blocked: the newer attempt asks" "$(field line)" "an archived log of an older attempt does not clear the record"
assert_equals "- Blocked: the newer attempt asks" "$(field reopened)" "the record still holds after a new driver reads it"
probe same
assert_equals "null" "$(field line)" "the archived copy of the same log still clears the record"
probe old-record
assert_equals "- Blocked: kept" "$(field line)" "a record with no logTime still loads"

echo ""
echo "=== req-008: the headers state the rules ==="
assert_contains "logTime" "$(grep '^//' "$STOPS")" "step-stops.mjs names the logTime field"
assert_contains "held a stop at the start" "$(grep '^//' "$DRIVER")" "the driver header names the record rule for a free resume"

print_summary
