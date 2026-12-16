#!/usr/bin/env bash
# Tests for feature 0000741-new-plan-scan-causes, req-001 to req-003:
# the test impact scan has a Driver environment cause, a Rule edit cause,
# and a New pack folder cause. The scan stays at 25 lines or fewer.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"
REF="$ZERO_DIR/skills/ravintio-plan/references/test-impact-causes.md"

echo ""
echo "=== REQ-001 AC-1: the driver environment cause names its trigger and suite ==="
assert_rule piv-cause-driver-environment "Driver environment" "adds or removes a variable" "driver's child environment" "test-0000151-req-013-roadmap-telemetry-labels.sh"

echo ""
echo "=== REQ-002 AC-1: the rule edit cause names its grep and target section ==="
assert_rule piv-cause-rule-edit "Rule edit" 'assert_rule {id}' "## Test impact"

echo ""
echo "=== REQ-003 AC-1: the new pack folder cause names the suites ==="
assert_rule piv-cause-pack-folder "New pack folder" "top-level folder under" "test-0000019-req-005-self-description-check.sh" "test-0000042-req-009-pack-identifiers.sh"

echo ""
echo "=== REQ-003 AC-2: the new pack folder cause names the README work ==="
assert_rule piv-cause-pack-folder "README pack table" 'README.md' '## Component Paths'

echo ""
echo "=== REQ-003 AC-3: the scan holds 25 lines or fewer ==="
SECTION=$(awk '/^## Test impact scan/{f=1;next} /^## /{f=0} f' "$PLAN")
LINES=$( (printf '%s\n' "$SECTION"; cat "$REF") | grep -c . || true)
assert_equals "yes" "$([ "$LINES" -le "$SCAN_LINE_CAP" ] && echo yes || echo no)" "REQ-003 AC-3: the scan holds $LINES lines (cap $SCAN_LINE_CAP)"

echo ""
echo "=== REQ-003 AC-3: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/references/test-impact-causes.md tests/test-0000741-req-001-003-new-scan-causes.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
