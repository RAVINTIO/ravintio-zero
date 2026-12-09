#!/usr/bin/env bash
# Test: 0000840 req-009 suite-slots
# clean-clone-test.mjs takes a suite slot before it runs, and the chart holds a Suite concurrency field.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SCRIPT="$ZERO_DIR/scripts/clean-clone-test.mjs"
CHART="$ZERO_DIR/scripts/initiative-chart.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/suite-slots.XXXXXX")"
require_workspace "$WORK"
HELD=""
cleanup() {
  for p in $HELD; do kill "$p" 2>/dev/null; done
  rm -rf "$WORK"
}
trap cleanup EXIT

REPO="$WORK/repo"
mkdir -p "$REPO"
git -C "$REPO" init -q
git -C "$REPO" config user.email t@example.com
git -C "$REPO" config user.name t
printf 'x\n' > "$REPO/a.txt"
git -C "$REPO" commit -q --allow-empty -m empty
git -C "$REPO" update-index --add a.txt
git -C "$REPO" commit -q -m init

ROOT="$WORK/root"
SLOTS="$ROOT/plan/.initiative-logs/suite-slots"
export RAVINTIO_SUITE_SLOT_POLL_MS=100

# Starts a live holder and records its slot file.
hold() {
  mkdir -p "$SLOTS"
  sleep 60 &
  local p=$!
  HELD="$HELD $p"
  printf '%s\n' "$p" > "$SLOTS/slot-$p"
  LAST_HOLDER=$p
}

run_suite() {
  (cd "$REPO" && RAVINTIO_INITIATIVE_ROOT="$ROOT" exec node "$SCRIPT" -- "$@")
}

wait_for() {
  local i
  for i in $(seq 1 100); do
    if eval "$1"; then return 0; fi
    sleep 0.1
  done
  return 1
}

echo "=== AC-1: a third suite waits at a count of 2 ==="
export RAVINTIO_SUITE_SLOTS=2
hold; FIRST=$LAST_HOLDER
hold
run_suite true >"$WORK/third.out" 2>"$WORK/third.err" &
THIRD=$!
wait_for "grep -q 'waiting for a suite slot' '$WORK/third.err'"
assert_equals "0" "$?" "the third run prints the waiting line"
sleep 0.5
assert_equals "yes" "$(kill -0 "$THIRD" 2>/dev/null && echo yes || echo no)" "the third run still waits with two live holders"
assert_equals "1" "$(grep -c 'waiting for a suite slot' "$WORK/third.err")" "the waiting line prints once"
kill "$FIRST"; rm -f "$SLOTS/slot-$FIRST"
wait "$THIRD"; RC=$?
assert_equals "0" "$RC" "the third run starts and ends after a holder exits"
assert_contains "clean-clone-test: waited " "$(cat "$WORK/third.err")" "AC-3: the run prints the waited line"
assert_contains "s for a suite slot" "$(cat "$WORK/third.err")" "AC-3: the waited line names seconds"
assert_contains "clean-clone-test: head " "$(head -1 "$WORK/third.out")" "the head line comes first on stdout"
assert_equals "clean-clone-test: exit 0" "$(tail -1 "$WORK/third.err")" "the exit line stays last on stderr"
assert_equals "no" "$([ -e "$SLOTS/slot-$THIRD" ] && echo yes || echo no)" "the third run frees its slot"
for p in $HELD; do kill "$p" 2>/dev/null; done; HELD=""; rm -rf "$ROOT"

echo "=== AC-2: a dead holder frees its slot ==="
export RAVINTIO_SUITE_SLOTS=1
mkdir -p "$SLOTS"
sleep 0 & DEAD=$!; wait "$DEAD"
printf '%s\n' "$DEAD" > "$SLOTS/slot-$DEAD"
run_suite true >"$WORK/dead.out" 2>"$WORK/dead.err"; RC=$?
assert_equals "0" "$RC" "a run with a dead holder succeeds"
assert_not_contains "waiting" "$(cat "$WORK/dead.err")" "no waiting line for a dead holder"
assert_equals "no" "$([ -e "$SLOTS/slot-$DEAD" ] && echo yes || echo no)" "the dead holder's file is removed"

echo "=== the slot is freed on every exit ==="
run_suite bash -c 'exit 5' >/dev/null 2>&1; RC=$?
assert_equals "5" "$RC" "a failing command passes its code through"
assert_equals "0" "$(ls "$SLOTS" | wc -l | tr -d ' ')" "a failing command frees the slot"
(cd "$REPO" && RAVINTIO_INITIATIVE_ROOT="$ROOT" exec node "$SCRIPT" -- sleep 30) >/dev/null 2>&1 &
SIG=$!
wait_for "[ -e '$SLOTS/slot-$SIG' ]"
assert_equals "0" "$?" "a running suite holds slot-{pid}"
assert_equals "$SIG" "$(tr -d '\n' < "$SLOTS/slot-$SIG" 2>/dev/null)" "the slot file holds the process id"
kill -TERM "$SIG"; wait "$SIG" 2>/dev/null
assert_equals "no" "$([ -e "$SLOTS/slot-$SIG" ] && echo yes || echo no)" "a signal frees the slot"
(cd "$REPO" && RAVINTIO_INITIATIVE_ROOT="$ROOT" exec node "$SCRIPT" -- sleep 30) >/dev/null 2>&1 &
SIG=$!
wait_for "[ -e '$SLOTS/slot-$SIG' ]"
kill -INT "$SIG"; wait "$SIG" 2>/dev/null
assert_equals "no" "$([ -e "$SLOTS/slot-$SIG" ] && echo yes || echo no)" "an interrupt frees the slot"

echo "=== no initiative takes no slot ==="
(cd "$REPO" && env -u RAVINTIO_INITIATIVE_ROOT node "$SCRIPT" -- true) >/dev/null 2>&1; RC=$?
assert_equals "0" "$RC" "a run with no initiative root succeeds"

echo "=== a symlinked slot folder is refused ==="
rm -rf "$ROOT"; mkdir -p "$ROOT/plan/.initiative-logs" "$WORK/elsewhere"
ln -s "$WORK/elsewhere" "$SLOTS"
run_suite true >/dev/null 2>"$WORK/link.err"; RC=$?
assert_equals "2" "$RC" "a symlinked slot folder exits 2"
assert_equals "0" "$(ls "$WORK/elsewhere" | wc -l | tr -d ' ')" "nothing lands behind the symlink"

echo "=== the chart field ==="
printf '**Concurrency:** 3\n\n## Steps\n\n| Step | Feature | After | Status | Lane |\n|---|---|---|---|---|\n| 1 | 0000001-a | none | ready | l |\n' > "$WORK/none.md"
sed 's/^\*\*Concurrency:\*\* 3/**Concurrency:** 3\n**Suite concurrency:** 4/' "$WORK/none.md" > "$WORK/four.md"
sed 's/^\*\*Concurrency:\*\* 3/**Concurrency:** 3\n**Suite concurrency:** 0/' "$WORK/none.md" > "$WORK/zero.md"
chart() {
  node --input-type=module -e "
import { readFileSync } from 'node:fs';
import { parseChart } from '$CHART';
try { const r = parseChart(readFileSync('$1', 'utf8')); console.log(JSON.stringify([r.suiteConcurrency, r.hasSuiteConcurrency, r.concurrency, r.steps.length])); }
catch (e) { console.log('ERR ' + e.message); }" 2>&1
}
assert_equals "[2,false,3,1]" "$(chart "$WORK/none.md")" "a chart without the field defaults to 2 and parses as before"
assert_equals "[4,true,3,1]" "$(chart "$WORK/four.md")" "the field sets the suite concurrency"
assert_contains "ERR Suite concurrency" "$(chart "$WORK/zero.md")" "zero is refused"

RUN_SRC="$(cat "$SCRIPT_DIR/../scripts/initiative-run.mjs")"
assert_contains "RAVINTIO_SUITE_SLOTS: String(rec.suiteSlots" "$RUN_SRC" "the driver passes the chart's suite slot count to each step"

print_summary
