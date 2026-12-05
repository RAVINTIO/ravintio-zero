#!/usr/bin/env bash
# Tests for feature 0000737-driver-live-stops-and-resumes, req-001: live stop record (ADR 0385).
#
# A stub claude on PATH stands in for the model. It writes a Blocked: line to the step build log,
# then waits until the driver has written plan/.initiative-logs/step-{n}.stop.json under the main
# root. The wait is bounded: 30 s, or 5 s after an earlier wait in this run timed out. The suite
# covers the serial driver and the concurrent driver. Nothing reaches the network.
# REGRESSION-CANDIDATE: covers a stop that a step rewrites while it runs, tagged for human review

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

# A step session exports these. The fixtures must not see the real initiative.
unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t737.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT
export GIT_CEILING_DIRECTORIES="$WORK"
export WAIT_MARK="$WORK/wait-timed-out"
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

# Write the scheduler fixture stubs first, then replace its stub claude with the one below. The
# fixture keeps an executable stub claude, so make_repo leaves this one in place.
mkdir -p "$WORK/bin"
_write_stubs
cat > "$WORK/bin/claude" <<'STUB'
#!/usr/bin/env bash
# Stub claude. STUB_MODE applies to step 1. Every later step merges.
#   rewrite  writes a Blocked: line, waits for the record, rewrites the line, does not merge
#   resolve  writes a Blocked: line, waits for the record, adds a Resolved: line, merges
#   merge    merges
#   idle     does nothing
# It prints no session id, so the driver never resumes it.
last="${!#}"
n=1
[[ "$last" =~ step\ ([0-9]+) ]] && n="${BASH_REMATCH[1]}"
d="$STUB_DIR"
log=plan/current/build-log.md
rec="${RAVINTIO_INITIATIVE_ROOT:-$PWD}/plan/.initiative-logs/step-$n.stop.json"

merge() {
  if [ -n "${RAVINTIO_INITIATIVE_CONTROL:-}" ]; then
    printf '%s\n' "$((100 + n))" > "$RAVINTIO_INITIATIVE_CONTROL/ready"
    return
  fi
  local rm=plan/current-initiative/initiative.md
  printf 'I-C Run: step %s done\n' "$n" >> "$log"
  if [ "$n" = 2 ]; then
    mkdir -p plan/_archive
    mv plan/current-initiative "plan/_archive/0000050-demo-initiative-2026-10-23"
  else
    sed -i.bak -E "s/^position: .*/position: $((n + 1))/" "$rm" && rm -f "$rm.bak"
  fi
}

block_and_wait() {
  local limit=30 end
  [ -e "$WAIT_MARK" ] && limit=5
  printf -- '- Blocked: step %s cannot go on\n' "$n" >> "$log"
  end=$((SECONDS + limit))
  while [ "$SECONDS" -lt "$end" ]; do
    if [ -s "$rec" ]; then
      : > "$d/record.seen"
      return 0
    fi
    sleep 0.1
  done
  : > "$WAIT_MARK"
}

mode="${STUB_MODE:-merge}"
[ "$n" = 1 ] || mode=merge
case "$mode" in
  rewrite)
    block_and_wait
    sed 's/^- Blocked:/- Finding:/' "$log" > "$d/log.new" && cat "$d/log.new" > "$log"
    ;;
  resolve)
    block_and_wait
    printf -- '- Resolved: the human answered\n' >> "$log"
    merge
    ;;
  merge) merge ;;
  idle) ;;
esac
exit 0
STUB
chmod +x "$WORK/bin/claude"

# Prints the root of a serial fixture: two steps, no git repository.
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
  : > "$d/plan/current/build-log.md"
  printf '%s' "$d"
}

# run_serial <root> <mode>. Sets OUT and CODE.
run_serial() {
  OUT="$(cd "$1" && PATH="$WORK/bin:$PATH" RAVINTIO_TEMP_PATH_LIMIT=4096 \
    STUB_DIR="$(dirname "$1")/stub" STUB_MODE="$2" node "$DRIVER" --root "$1" 2>&1)"
  CODE=$?
}

record_path() { printf '%s' "$1/plan/.initiative-logs/step-1.stop.json"; }

# seed_record <root> <feature id> <line> <resolved count>
seed_record() {
  mkdir -p "$1/plan/.initiative-logs"
  chmod 700 "$1/plan/.initiative-logs"
  printf '{"featureId":"%s","line":"%s","resolved":%s}\n' "$2" "$3" "$4" > "$(record_path "$1")"
  chmod 600 "$(record_path "$1")"
}

# Prints one field of the record, or "missing".
record_field() {
  node -e 'try { const r = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")); console.log(r[process.argv[2]]); } catch { console.log("missing"); }' \
    "$(record_path "$1")" "$2"
}

# Prints the permission bits of the record in octal, or "missing". Node reads them the same way
# on macOS and Linux, where the stat flags differ.
record_mode() {
  node -e 'try { console.log((require("fs").statSync(process.argv[1]).mode & 0o777).toString(8)); } catch { console.log("missing"); }' \
    "$(record_path "$1")"
}

yes_no() { [ -e "$1" ] && echo yes || echo no; }

LIVE="- Blocked: step 1 cannot go on"
KEPT="- Blocked: kept from an earlier driver"

echo ""
echo "=== req-001 AC-1: a rewritten line still stops the step (serial) ==="
R="$(make_serial s1)"
printf -- '- Resolved: an earlier question\n' >> "$R/plan/current/build-log.md"
run_serial "$R" rewrite
assert_equals "yes" "$(yes_no "$(dirname "$R")/stub/record.seen")" "AC-1 (serial): the driver wrote the record while the session ran"
assert_equals "0" "$(grep -c 'Blocked:' "$R/plan/current/build-log.md")" "AC-1 (serial): the session rewrote the Blocked: line"
assert_equals "1" "$CODE" "AC-1 (serial): driver exits 1"
assert_contains "I-C Run: Blocked: step 1 stopped. $LIVE" "$OUT" "AC-1 (serial): the stop line repeats the Blocked: line"
assert_equals "0000051-a" "$(record_field "$R" featureId)" "AC-1 (serial): the record names the feature id"
assert_equals "$LIVE" "$(record_field "$R" line)" "AC-1 (serial): the record holds the line"
assert_equals "1" "$(record_field "$R" resolved)" "AC-1 (serial): the record holds the count of Resolved: lines"
assert_equals "600" "$(record_mode "$R")" "AC-1 (serial): the record has mode 600"

echo ""
echo "=== req-001 AC-1: a rewritten line still stops the step (concurrent) ==="
R="$(make_repo c1 1 '1||')"
STUB_MODE=rewrite run_sched "$R"
assert_equals "yes" "$(yes_no "$(dirname "$R")/stub/record.seen")" "AC-1 (concurrent): the driver wrote the record while the session ran"
assert_equals "1" "$CODE" "AC-1 (concurrent): driver exits 1"
assert_contains "I-C Run: Blocked: step 1 stopped. $LIVE" "$OUT" "AC-1 (concurrent): the stop line repeats the Blocked: line"
assert_equals "0000051-s1" "$(record_field "$R" featureId)" "AC-1 (concurrent): the record under the main root names the feature id"
assert_equals "$LIVE" "$(record_field "$R" line)" "AC-1 (concurrent): the record holds the line"
assert_equals "0" "$(record_field "$R" resolved)" "AC-1 (concurrent): the record holds the count of Resolved: lines"
assert_equals "600" "$(record_mode "$R")" "AC-1 (concurrent): the record has mode 600"

echo ""
echo "=== req-001 AC-2: a resolve clears the stop ==="
R="$(make_serial s2)"
run_serial "$R" resolve
assert_equals "yes" "$(yes_no "$(dirname "$R")/stub/record.seen")" "AC-2 (live): the driver recorded the stop first"
assert_equals "0" "$CODE" "AC-2 (live): driver exits 0 at delivery"
assert_not_contains "step 1 stopped" "$OUT" "AC-2 (live): the record adds no stop"
assert_equals "no" "$(yes_no "$(record_path "$R")")" "AC-2 (live): the record is gone"

R="$(make_serial s3)"
seed_record "$R" 0000051-a "$KEPT" 0
printf -- '- Resolved: the human answered\n' >> "$R/plan/current/build-log.md"
run_serial "$R" merge
assert_equals "0" "$CODE" "AC-2 (on disk): driver exits 0 at delivery"
assert_not_contains "$KEPT" "$OUT" "AC-2 (on disk): the record adds no stop"
assert_equals "no" "$(yes_no "$(record_path "$R")")" "AC-2 (on disk): the record is gone"

R="$(make_serial s4)"
seed_record "$R" 0000051-a "$KEPT" 1
printf -- '- Resolved: an earlier question\n' >> "$R/plan/current/build-log.md"
run_serial "$R" idle
assert_contains "I-C Run: Blocked: step 1 stopped. $KEPT" "$OUT" "AC-2 (no later line): an equal Resolved: count keeps the stop"
assert_equals "yes" "$(yes_no "$(record_path "$R")")" "AC-2 (no later line): the record stays"

echo ""
echo "=== req-001 AC-3: a new driver keeps the stop ==="
R="$(make_serial s5)"
seed_record "$R" 0000051-a "$KEPT" 0
run_serial "$R" idle
assert_equals "1" "$CODE" "AC-3: driver exits 1"
assert_contains "I-C Run: Blocked: step 1 stopped. $KEPT" "$OUT" "AC-3: the stop line repeats the recorded line"
assert_equals "yes" "$(yes_no "$(record_path "$R")")" "AC-3: the record stays"
assert_equals "600" "$(record_mode "$R")" "AC-3: the record keeps mode 600"

R="$(make_serial s6)"
seed_record "$R" 0000099-other "$KEPT" 0
run_serial "$R" merge
assert_equals "0" "$CODE" "AC-3 (other feature): driver exits 0 at delivery"
assert_not_contains "$KEPT" "$OUT" "AC-3 (other feature): the driver ignores the record"

print_summary
