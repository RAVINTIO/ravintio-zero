#!/usr/bin/env bash
# Tests for feature 0000885-refused-writes-and-strict-mode, req-004 and req-005:
# the strict banner names its cause and the effect of the ack write, never prints
# ack file content, and gains no quiet path (ADR-0401).

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
unset RAVINTIO_TEST_QUIET
source "$SCRIPT_DIR/helpers/assert.sh"

HOOK="$SCRIPT_DIR/../hooks/enforcement/check-orchestrator-presence.mjs"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# make_ws <name>: a workspace in strict mode, with no ack file.
make_ws() {
  local ws="$WORK/$1"
  mkdir -p "$ws/plan"
  echo "0000885-test" > "$ws/plan/.orchestrator-active"
  : > "$ws/plan/.orchestrator-strict"
  printf '%s' "$ws"
}

# run_hook <workspace> <step: 1 or 0> <session id, may be empty>
run_hook() {
  local ws="$1" step="$2" sid="$3" payload
  if [ -n "$sid" ]; then
    payload="$(printf '{"cwd":"%s","session_id":"%s"}' "$ws" "$sid")"
  else
    payload="$(printf '{"cwd":"%s"}' "$ws")"
  fi
  if [ "$step" = "1" ]; then
    printf '%s' "$payload" | RAVINTIO_INITIATIVE_STEP=1 node "$HOOK" 2>/dev/null
  else
    printf '%s' "$payload" | env -u RAVINTIO_INITIATIVE_STEP node "$HOOK" 2>/dev/null
  fi
}

echo ""
echo "=== REQ-004 AC-1: no ack file ==="
WS="$(make_ws a)"
assert_contains "Cause: no ack file holds a session id yet" "$(run_hook "$WS" 1 NEW)" "REQ-004 AC-1: the banner names the missing ack"

echo ""
echo "=== REQ-004 AC-2: a mismatched ack, and its content stays out ==="
WS="$(make_ws b)"
echo "2026-12-13T12:00:00Z" > "$WS/plan/.orchestrator-ack"
OUT="$(run_hook "$WS" 1 NEW)"
assert_contains "Cause: an ack file holds a value that is not this session id" "$OUT" "REQ-004 AC-2: the banner names the mismatch"
assert_not_contains "2026-12-13T12:00:00Z" "$OUT" "REQ-004 AC-2: the banner does not print the ack content"

echo ""
echo "=== REQ-004 AC-3: no session id ==="
WS="$(make_ws c)"
assert_contains "Cause: the hook received no session id" "$(run_hook "$WS" 1 "")" "REQ-004 AC-3: the banner names the missing session id"

echo ""
echo "=== REQ-005 AC-1: the banner states the ack effect ==="
WS="$(make_ws d)"
OUT="$(run_hook "$WS" 1 NEW)"
assert_contains "STRICT MODE" "$OUT" "REQ-005 AC-1: the banner prints with no marker in the source repo"
assert_contains "can change a tracked file" "$OUT" "REQ-005 AC-1: the banner states the ack effect"

echo ""
echo "=== REQ-005 AC-2: the coordinator banner keeps its cause ==="
WS="$(make_ws e)"
mkdir -p "$WS/plan/current-initiative"
printf -- '---\nstatus: "active"\n---\n' > "$WS/plan/current-initiative/initiative.md"
echo "OLD" > "$WS/plan/.initiative-ack"
OUT="$(run_hook "$WS" 0 NEW)"
assert_contains "Initiative presence is required" "$OUT" "REQ-005 AC-2: the initiative banner prints"
assert_contains "Cause: an ack file holds a value that is not this session id" "$OUT" "REQ-005 AC-2: the initiative banner holds a cause"

echo ""
echo "=== REQ-005 AC-3: one silence stays and no other appears ==="
WS="$(make_ws f)"
sleep 30 & LIVE=$!
echo "$LIVE" > "$WS/plan/.suite-running"
assert_equals "" "$(run_hook "$WS" 1 NEW)" "REQ-005 AC-3: a live marker silences a step session"
assert_contains "STRICT MODE" "$(run_hook "$WS" 0 NEW)" "REQ-005 AC-3: a non-step session still gets the banner"
kill "$LIVE" 2>/dev/null; wait "$LIVE" 2>/dev/null
assert_contains "STRICT MODE" "$(run_hook "$WS" 1 NEW)" "REQ-005 AC-3: a dead marker still gets the banner"

echo ""
echo "=== A matching ack stays silent ==="
WS="$(make_ws g)"
echo "NEW" > "$WS/plan/.orchestrator-ack"
assert_equals "" "$(run_hook "$WS" 1 NEW)" "a matching ack prints nothing"

print_summary
