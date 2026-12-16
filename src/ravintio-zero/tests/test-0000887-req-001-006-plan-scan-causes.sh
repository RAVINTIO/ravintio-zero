#!/usr/bin/env bash
# Tests for feature 0000887-plan-scan-causes-for-anchors-and-living-docs, req-001 to req-006:
# the plan scan causes name anchor placement, the enclosing rule grep, git in a caller's repo,
# section readers, the step log guard, and living doc edits. The scan stays at 25 lines or fewer.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"
REF="$ZERO_DIR/skills/ravintio-plan/references/test-impact-causes.md"

echo ""
echo "=== REQ-001 AC-1: a new anchor goes after the last bullet of the rule above it ==="
assert_rule piv-cause-anchor-edit "after the last bullet of the rule above it"

echo ""
echo "=== REQ-001 AC-2: the anchor edit cause keeps its key terms ==="
assert_rule piv-cause-anchor-edit "Anchor edit" "wc -c" "setup" "assert_"

echo ""
echo "=== REQ-002 AC-1 and AC-2: the enclosing rule grep ==="
assert_rule piv-cause-anchor-edit "inside the text" 'assert_rule {enclosing id}' "list each match"

echo ""
echo "=== REQ-003 AC-1 and AC-2: git in a caller's repo ==="
assert_rule piv-cause-diff-reader "Git in a caller's repo" "embedded bare repository"
assert_rule piv-cause-diff-reader "Diff reader" "add, rename, and delete"

echo ""
echo "=== REQ-004 AC-1 and AC-2: suites that read a section ==="
assert_rule piv-cause-reference-edit "orch_section" "heading" "count"
assert_rule piv-cause-reference-edit "test-0000151-req-011-orchestrator-references-split.sh" "every base line" "boot template" "read the cap from the suite"

echo ""
echo "=== REQ-005 AC-1 and AC-2: the step log guard ==="
assert_rule piv-cause-new-test-file "test-0000314-req-003-suite-keeps-step-logs.sh" '$LOGS'
assert_rule piv-cause-new-test-file "Non-suite file" "Source copy" "run-tests.sh" "run-tests.ps1"

echo ""
echo "=== REQ-006 AC-1: the living doc edit ==="
assert_rule piv-cause-fixture-pinned "Living doc edit" 'docs/' "ravintio-zero/tests/" "## Test impact"

echo ""
echo "=== REQ-006 AC-2: the scan holds 25 lines or fewer ==="
SECTION=$(awk '/^## Test impact scan/{f=1;next} /^## /{f=0} f' "$PLAN")
LINES=$( (printf '%s\n' "$SECTION"; cat "$REF") | grep -c . || true)
assert_equals "yes" "$([ "$LINES" -le "$SCAN_LINE_CAP" ] && echo yes || echo no)" "REQ-006 AC-2: the scan holds $LINES lines (cap $SCAN_LINE_CAP)"

echo ""
echo "=== REQ-006 AC-3: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/references/test-impact-causes.md tests/test-0000887-req-001-006-plan-scan-causes.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
