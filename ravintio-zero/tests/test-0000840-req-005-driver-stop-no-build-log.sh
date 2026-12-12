#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, req-005: a stop before the build log
# (driver half, AC-1 and AC-3).
#
# A stub claude on PATH ends its session with a result event and writes no build log. The suite
# checks that the driver records a Question: or Blocked: line from the last line of the result and
# stops the step. It covers the serial driver and the concurrent driver. It also checks that the
# P0 start actions tell a step to write the build log first. Nothing reaches the network.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

# A step session exports these. The fixtures must not see the real initiative.
unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN \
  RAVINTIO_STEP_SANDBOX

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t840r5.XXXXXX")"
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
# Stub claude. It writes no build log and never merges. STUB_REPLY holds the text of the result.
printf '%s\n' "$*" >> "$STUB_DIR/claude.log"
printf '{"type":"result","subtype":"success","result":"%s"}\n' "${STUB_REPLY:-Done.}"
exit 0
STUB
chmod +x "$WORK/bin/claude"

# Prints the root of a serial fixture: two steps, no git repository, no build log.
make_serial() {
  local d="$WORK/$1/root"
  mkdir -p "$WORK/$1/stub" "$d/plan/current-initiative"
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
  printf '%s' "$d"
}

# Prints the root of a concurrent fixture with no build log in the repository.
make_concurrent() {
  local r
  r="$(make_repo "$1" 1 '1||')"
  git -C "$r" rm -q -f plan/current/build-log.md
  git -C "$r" commit -q -m "no build log"
  git -C "$r" push -q origin "$BRANCH_NAME"
  git -C "$r" fetch -q origin
  printf '%s' "$r"
}

# run_serial <root> <reply>. Sets OUT and CODE.
run_serial() {
  OUT="$(cd "$1" && PATH="$WORK/bin:$PATH" RAVINTIO_TEMP_PATH_LIMIT=4096 \
    STUB_DIR="$(dirname "$1")/stub" STUB_REPLY="$2" node "$DRIVER" --root "$1" 2>&1)"
  CODE=$?
}

record_path() { printf '%s' "$1/plan/.initiative-logs/step-1.stop.json"; }

# Prints one field of the record, or "missing".
record_field() {
  node -e 'try { const r = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")); console.log(r[process.argv[2]]); } catch { console.log("missing"); }' \
    "$(record_path "$1")" "$2"
}

Q="P0 Discovery: Question: which store holds the data?"

echo ""
echo "=== req-005 AC-1: a Question: line with no build log is recorded (serial) ==="
R="$(make_serial s1)"
run_serial "$R" "Discovery needs an answer.\\n$Q"
assert_equals "1" "$CODE" "AC-1 (serial): driver exits 1"
assert_contains "I-C Run: Blocked: step 1 stopped. $Q" "$OUT" "AC-1 (serial): the stop line repeats the Question: line"
assert_equals "$Q" "$(record_field "$R" line)" "AC-1 (serial): the record holds the line"
assert_equals "0000051-a" "$(record_field "$R" featureId)" "AC-1 (serial): the record names the feature id"
assert_equals "0" "$(record_field "$R" resolved)" "AC-1 (serial): the record holds no Resolved: lines"

echo ""
echo "=== req-005 AC-1: a Blocked: line with a time and a list marker is recorded (serial) ==="
R="$(make_serial s2)"
B="- 13:41 I-C Run: Blocked: the sandbox refused the write"
run_serial "$R" "$B"
assert_equals "1" "$CODE" "AC-1 Blocked (serial): driver exits 1"
assert_equals "$B" "$(record_field "$R" line)" "AC-1 Blocked (serial): the record holds the line"

echo ""
echo "=== req-005: a stop line that is not the last line leaves no record (serial) ==="
R="$(make_serial s3)"
run_serial "$R" "$Q\\nThe step then carried on."
assert_equals "missing" "$(record_field "$R" line)" "not last (serial): the driver writes no record"

echo ""
echo "=== req-005: a reply with no stop line leaves no record (serial) ==="
R="$(make_serial s4)"
run_serial "$R" "All done."
assert_equals "missing" "$(record_field "$R" line)" "no stop (serial): the driver writes no record"

echo ""
echo "=== req-005 AC-1: a Question: line with no build log is recorded (concurrent) ==="
R="$(make_concurrent c1)"
STUB_REPLY="Discovery needs an answer.\\n$Q" run_sched "$R"
assert_equals "1" "$CODE" "AC-1 (concurrent): driver exits 1"
assert_contains "I-C Run: Blocked: step 1 stopped. $Q" "$OUT" "AC-1 (concurrent): the stop line repeats the Question: line"
assert_equals "$Q" "$(record_field "$R" line)" "AC-1 (concurrent): the record under the main root holds the line"
assert_equals "0000051-s1" "$(record_field "$R" featureId)" "AC-1 (concurrent): the record names the feature id"

echo ""
echo "=== req-005 AC-3: the P0 start actions order the build log first ==="
assert_rule p0-start-stop-build-log-first "stops at P0" "build log" "stop line"

print_summary
