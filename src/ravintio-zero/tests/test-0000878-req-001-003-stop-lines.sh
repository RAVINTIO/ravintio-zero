#!/usr/bin/env bash
# Tests for feature 0000878-stop-lines-and-the-step-lifecycle, req-001 and req-003.
#
# req-001: a Resolved: line with a list marker, an hh:mm time, and a short prefix clears a stop in
# step-stops.mjs and in initiative-status.mjs.
# req-003: initiative-status.mjs names a running step whose log ends on a result event.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

STOPS="$SCRIPT_DIR/../scripts/step-stops.mjs"
STATUS="$SCRIPT_DIR/../scripts/initiative-status.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio_878_001_XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

# make_repo <name> <position> <status...>: a chart with one step per status word, steps 1..n.
make_repo() {
  local d="$WORK/$1" pos="$2" n=0 s; shift 2
  mkdir -p "$d/plan/current-initiative" "$d/plan/.initiative-control" "$d/plan/.initiative-logs"
  {
    printf -- '---\nstatus: active\nposition: %s\n---\n# Initiative\n\n## Steps\n\n' "$pos"
    printf '| Step | Feature id | Title | Bump | Version | Status |\n|---|---|---|---|---|---|\n'
    for s in "$@"; do
      n=$((n + 1))
      printf '| %s | %07d-feat-%s | Title %s | minor | 1.%s.0 | %s |\n' "$n" "$n" "$n" "$n" "$s" "$s"
    done
  } > "$d/plan/current-initiative/initiative.md"
  echo "$d"
}

control() { mkdir -p "$1/plan/.initiative-control/step-$2"; printf '%s\n' "${4:-}" > "$1/plan/.initiative-control/step-$2/$3"; }
wt_log() { mkdir -p "$1/plan/.initiative-worktrees/step-$2/plan/current"; printf '%s\n' "$3" >> "$1/plan/.initiative-worktrees/step-$2/plan/current/build-log.md"; }
run() { local root="$1"; shift; OUT="$(node "$STATUS" --root "$root" "$@" 2>&1)"; CODE=$?; }

# block_in <text>: prints the open block that step-stops.mjs finds, or "none".
block_in() {
  TEXT="$1" STOPS_FILE="$STOPS" node --input-type=module -e '
    const { blockIn } = await import(process.env.STOPS_FILE);
    const r = blockIn(process.env.TEXT);
    console.log(r === null ? "none" : r);
  '
}

echo ""
echo "=== req-001 AC-1: a timed Resolved line clears the block ==="
T=$'14:01 P0 Discovery: Blocked: x\n18:41 P0 Discovery: Resolved: y'
assert_equals "none" "$(block_in "$T")" "AC-1: timed and prefixed Resolved clears the block"
T=$'- 14:01 P0 Discovery: Blocked: x\n- 18:41 P0 Discovery: Resolved: y'
assert_equals "none" "$(block_in "$T")" "AC-1: bulleted, timed Resolved clears the block"
T=$'Blocked: x\nResolved: y'
assert_equals "none" "$(block_in "$T")" "AC-1: a bare Resolved still clears the block"

echo ""
echo "=== req-001 AC-2: the status script shows no stop ==="
R="$(make_repo a 2 merged running pending)"
control "$R" 2 running
wt_log "$R" 2 "14:01 P0 Discovery: Blocked: x"
wt_log "$R" 2 "18:41 P0 Discovery: Resolved: y"
run "$R"
assert_equals "0" "$CODE" "AC-2: exits 0"
assert_contains "I-C Run: status: no live stops" "$OUT" "AC-2: no live stops"

echo ""
echo "=== req-001 AC-3: a prose line does not clear a stop ==="
T=$'P0 Discovery: Blocked: x\nWe have Resolved: nothing'
assert_equals "P0 Discovery: Blocked: x" "$(block_in "$T")" "AC-3: prose keeps the block"

echo ""
echo "=== req-003 AC-1: an ended session is named ==="
R="$(make_repo b 2 merged running pending)"
control "$R" 2 running
printf '%s\n' '{"type":"assistant","message":{}}' '{"type":"result","subtype":"success","result":"Done."}' > "$R/plan/.initiative-logs/step-2.log"
run "$R"
assert_equals "0" "$CODE" "AC-1: exits 0"
assert_contains "I-C Run: status: ended step 2: the session wrote its result and has not exited" "$OUT" "AC-1: ended line"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-1: the running line stays"

echo ""
echo "=== req-003 AC-2: a live session is not named ==="
R="$(make_repo c 2 merged running pending)"
control "$R" 2 running
printf '%s\n' '{"type":"result","result":"old"}' '{"type":"assistant","message":{}}' > "$R/plan/.initiative-logs/step-2.log"
run "$R"
assert_not_contains "ended step" "$OUT" "AC-2: no ended line"

echo ""
echo "=== req-003: a ready step is not named ==="
R="$(make_repo d 2 merged running pending)"
control "$R" 2 ready "#7"
printf '%s\n' '{"type":"result","result":"x"}' > "$R/plan/.initiative-logs/step-2.log"
run "$R"
assert_not_contains "ended step" "$OUT" "ready step: no ended line"

echo ""
echo "=== req-003: a large log reads its tail only ==="
R="$(make_repo e 2 merged running pending)"
control "$R" 2 running
{ head -c 1048576 /dev/zero | tr '\0' 'x'; printf '\n'; printf '%s\n' '{"type":"result","result":"x"}'; } > "$R/plan/.initiative-logs/step-2.log"
run "$R"
assert_contains "ended step 2" "$OUT" "large log: ended line from the tail"

echo ""
echo "=== req-003 AC-3: a symlinked log is refused ==="
R="$(make_repo f 2 merged running pending)"
control "$R" 2 running
printf '%s\n' '{"type":"result","result":"x"}' > "$WORK/real.log"
ln -s "$WORK/real.log" "$R/plan/.initiative-logs/step-2.log"
run "$R"
assert_equals "1" "$CODE" "AC-3: exits 1"
assert_contains "I-C Run: Blocked: refused a symlinked plan path" "$OUT" "AC-3: refusal line"

print_summary
