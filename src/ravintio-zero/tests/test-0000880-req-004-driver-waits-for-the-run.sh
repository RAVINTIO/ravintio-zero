#!/usr/bin/env bash
# Tests for feature 0000880 REQ-004: the driver queues a green archived PR only after the pipeline
# run finished (0000812).
# AC-1: a finished run queues the PR, and the wait gets the branch and commit.
# AC-2: a failed or open run keeps the resume path.
# AC-3: a wait script that cannot run keeps the resume path.
#
# A stub claude exits 0 with no ready file. A stub gh stands in for GitHub through RAVINTIO_GH_BIN,
# and a stub wait stands in for pipeline-wait.mjs through RAVINTIO_PIPELINE_WAIT_BIN.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/driver-wait.XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

SHA="0123456789abcdef0123456789abcdef01234567"

mkdir -p "$WORK/bin"
cat > "$WORK/bin/gh-stub" <<STUB
#!/usr/bin/env bash
printf '%s\n' "\$*" >> "\$STUB_DIR/gh.log"
ok='{"status":"COMPLETED","conclusion":"SUCCESS"}'
archived='{"path":"plan/_archive/0000051-s1-2026-11-29/build-report.md"}'
echo "[{\"number\":77,\"baseRefName\":\"initiative/0000050-demo\",\"headRefOid\":\"$SHA\",\"statusCheckRollup\":[\$ok],\"files\":[\$archived]}]"
STUB
chmod +x "$WORK/bin/gh-stub"

# The stub wait logs its arguments and PIPELINE_WAIT_SECONDS, then exits WAIT_EXIT.
cat > "$WORK/bin/wait-stub" <<'STUB'
#!/usr/bin/env bash
echo "args: $*" >> "$STUB_DIR/wait.log"
echo "seconds: ${PIPELINE_WAIT_SECONDS:-unset}" >> "$STUB_DIR/wait.log"
echo "pipeline-wait: stub"
exit "${WAIT_EXIT:-0}"
STUB
chmod +x "$WORK/bin/wait-stub"

yes_no() { [ -e "$1" ] && echo yes || echo no; }

# finish <name> <wait bin> <exit>: runs a step that ends with no ready file. Sets R, S, OUT, and CODE.
finish() {
  R="$(make_repo "$1" 1 '1||')"
  S="$(dirname "$R")/stub"
  WAIT_EXIT="$3" RAVINTIO_PIPELINE_WAIT_BIN="$2" RAVINTIO_GH_BIN="$WORK/bin/gh-stub" STUB_MODE_1=none STUB_DIR="$S" run_sched "$R"
}

echo ""
echo "=== REQ-004 AC-1: a finished run queues the PR ==="
finish finished "$WORK/bin/wait-stub" 0
assert_equals "0" "$CODE" "AC-1: driver exits 0"
assert_equals "1 77," "$(tr '\n' ',' < "$S/queue.log")" "AC-1: the queue ran for the PR"
assert_contains "args: --branch feat/0000051-s1 --sha $SHA" "$(cat "$S/wait.log")" "AC-1: the wait gets the branch and commit"
assert_contains "seconds: 60" "$(cat "$S/wait.log")" "AC-1: the wait limit is 60 seconds"
assert_contains "pr list --head feat/0000051-s1 --state open --json" "$(cat "$S/gh.log")" "AC-1: gh lists the PR by branch"
assert_contains "headRefOid" "$(cat "$S/gh.log")" "AC-1: gh lists the head commit"

echo ""
echo "=== REQ-004 AC-2: a failed or open run keeps the resume path ==="
for code in 1 2; do
  finish "wait-exit-$code" "$WORK/bin/wait-stub" "$code"
  assert_equals "1" "$CODE" "AC-2 (exit $code): driver exits 1"
  assert_contains "exited without reaching ready" "$OUT" "AC-2 (exit $code): the step stops as before"
  assert_equals "no" "$(yes_no "$S/queue.log")" "AC-2 (exit $code): the queue never ran"
  assert_not_contains "Queued:" "$OUT" "AC-2 (exit $code): prints no Queued line"
done

echo ""
echo "=== REQ-004 AC-3: a missing wait script keeps the resume path ==="
finish missing "$WORK/bin/no-such-wait" 0
assert_equals "1" "$CODE" "AC-3: driver exits 1"
assert_contains "exited without reaching ready" "$OUT" "AC-3: the step stops as before"
assert_equals "no" "$(yes_no "$S/queue.log")" "AC-3: the queue never ran"

print_summary
