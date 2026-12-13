#!/usr/bin/env bash
# Tests for feature 0000878-stop-lines-and-the-step-lifecycle, req-002: the driver ends a step
# session at its result event.
#
# A stub claude writes its ready file, prints a result event, starts a leftover process, and
# waits on it. The suite checks that the driver stops the session after a short grace period,
# stops the leftover process, runs the queue, and leaves an unrelated process alone. Nothing
# reaches the network.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

# A step session exports these. The fixtures must not see the real initiative.
unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN \
  RAVINTIO_STEP_SANDBOX

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t878r2.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
UNRELATED=""
trap '[ -n "$UNRELATED" ] && kill "$UNRELATED" 2>/dev/null; rm -rf "$WORK"' EXIT
export GIT_CEILING_DIRECTORIES="$WORK"
export RAVINTIO_GH_BIN=false
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

mkdir -p "$WORK/bin"
_write_stubs
# Replaces the stub claude. It writes ready, prints a result event, and waits on a leftover process.
cat > "$WORK/bin/claude" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "$((100 + 1))" > "$RAVINTIO_INITIATIVE_CONTROL/ready"
printf '{"type":"result","subtype":"success","is_error":false,"result":"I-D Advance: Ready: PR #101"}\n'
sleep "${STUB_LEFTOVER_SECONDS:-20}" &
printf '%s\n' "$!" > "$STUB_DIR/leftover.pid"
wait
exit 0
STUB
chmod +x "$WORK/bin/claude"

alive() { kill -0 "$1" 2>/dev/null; }

sleep 60 &
UNRELATED=$!

echo ""
echo "=== req-002 AC-1: a session with a leftover process ends ==="
R="$(make_repo a 1 '1||')"
START=$SECONDS
RAVINTIO_RESULT_GRACE_MS=300 run_sched "$R"
ELAPSED=$((SECONDS - START))
assert_equals "0" "$CODE" "AC-1: the driver exits 0"
assert_contains "merged" "$OUT" "AC-1: the queue ran"
assert_equals "merged" "$(origin_status "$R" 1)" "AC-1: the chart row reads merged"
if [ "$ELAPSED" -lt 15 ]; then
  echo "  PASS: AC-1: the driver ended the session within the grace period ($ELAPSED s)"
  PASS=$((PASS + 1))
else
  echo "  FAIL: AC-1: the driver waited $ELAPSED s for the leftover process"
  FAIL=$((FAIL + 1))
fi

echo ""
echo "=== req-002 AC-2: the leftover process stops ==="
LEFTOVER="$(cat "$WORK/a/stub/leftover.pid" 2>/dev/null || echo 0)"
if [ "$LEFTOVER" != "0" ] && ! alive "$LEFTOVER"; then
  echo "  PASS: AC-2: the leftover process no longer runs"
  PASS=$((PASS + 1))
else
  echo "  FAIL: AC-2: the leftover process $LEFTOVER still runs"
  FAIL=$((FAIL + 1))
  kill "$LEFTOVER" 2>/dev/null
fi

echo ""
echo "=== req-002 AC-3: an unrelated process survives ==="
if alive "$UNRELATED"; then
  echo "  PASS: AC-3: the unrelated process still runs"
  PASS=$((PASS + 1))
else
  echo "  FAIL: AC-3: the driver stopped an unrelated process"
  FAIL=$((FAIL + 1))
fi

print_summary
