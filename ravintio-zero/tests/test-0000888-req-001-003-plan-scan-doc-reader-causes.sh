#!/usr/bin/env bash
# Tests for feature 0000888-plan-scan-causes-for-doc-readers-and-pins, req-001 to req-003:
# the scan lists suites that read an edited doc, its limits, a trace anchor, or a line window.
# It also compares a new test file with the runner. A plan rule lists the edits for a human stop.
# The P3 test step names a detached run. The scan stays at 25 lines or fewer.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"
REF="$ZERO_DIR/skills/ravintio-plan/references/test-impact-causes.md"

echo ""
echo "=== REQ-001 AC-1: a doc edit lists the readers of the doc ==="
assert_rule piv-cause-fixture-pinned "Living doc edit" "limits" "how-zero-works-trace.tsv" "each edited rule anchor"

echo ""
echo "=== REQ-001 AC-2: a line window cause ==="
assert_rule piv-cause-fixture-pinned "Line window" "sed -n" "head -" "pushes a pinned line out of the window"

echo ""
echo "=== REQ-001 AC-3: the scan holds 25 lines or fewer ==="
SECTION=$(awk '/^## Test impact scan/{f=1;next} /^## /{f=0} f' "$PLAN")
LINES=$( (printf '%s\n' "$SECTION"; cat "$REF") | grep -c . || true)
assert_equals "yes" "$([ "$LINES" -le "$SCAN_LINE_CAP" ] && echo yes || echo no)" "REQ-001 AC-3: the scan holds $LINES lines (cap $SCAN_LINE_CAP)"

echo ""
echo "=== REQ-002 AC-1: a planned human stop lists the edits for each answer ==="
assert_rule plan-human-stop-edits "planned human stop" "each possible answer" "unit"
ROW=$(grep -F 'references/plan-rules.md' "$PLAN" || true)
assert_contains "human stop" "$ROW" "REQ-002 AC-1: the Pack Index row names a human stop"

echo ""
echo "=== REQ-002 AC-2: the P3 test step names a detached run ==="
assert_rule piv-p3-test-step "baseline-command.mjs" "repo's own test" "time limit" "detached" "7200000"

echo ""
echo "=== REQ-002 AC-3: the plan SKILL.md keeps 213 lines ==="
PLAN_LINES=$(wc -l < "$PLAN" | tr -d ' ')
assert_equals "213" "$PLAN_LINES" "REQ-002 AC-3: the plan SKILL.md keeps 213 lines"

echo ""
echo "=== REQ-003 AC-1: a new test file is compared with the runner ==="
assert_rule piv-cause-new-test-file "Discovery rule" "is_known_file" "run-tests.sh" "suite-shaped file in a subfolder"

echo ""
echo "=== REQ-003 AC-3: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/SKILL.md skills/ravintio-plan/references/plan-rules.md skills/ravintio-plan/references/test-impact-causes.md skills/ravintio-validate-and-accept/SKILL.md tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
