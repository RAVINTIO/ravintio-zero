#!/usr/bin/env bash
# Tests for feature 0000889-plan-rules-for-inputs-and-permissions, req-001 to req-003:
# the plan skill names what resets script state, asks for a real input sample, lists the
# exclusions of a permission and the cases of a contained process, lists the docs that a
# glob triggers, and gives each Test impact edit to a unit. The plan SKILL.md adds no line.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"

echo ""
echo "=== REQ-001 AC-1: a long-running script names what resets its state ==="
assert_rule plan-state-reset "adds state" "long-running script" "names what resets" "one acceptance criterion" "across that reset"

echo ""
echo "=== REQ-001 AC-2: a host-written input has a real sample ==="
assert_rule plan-input-sample "another program writes" "captured from a real run" "One test reads"

echo ""
echo "=== REQ-002 AC-1: a permission by reference lists its exclusions ==="
assert_rule plan-permission-exclusions "by reference" "reads that text" "must exclude" "one acceptance criterion for each"

echo ""
echo "=== REQ-002 AC-2: a contained process lists its cases ==="
assert_rule plan-contained-process-cases "contains or sandboxes" "leave behind" "hands it" "one acceptance criterion for each case"

echo ""
echo "=== REQ-003 AC-1: a glob that triggers a doc adds it to the living docs unit ==="
assert_rule plan-living-docs-triggers "update_when" "docs/manifest/" "living docs unit" "docs-check.mjs ship"

echo ""
echo "=== REQ-003 AC-2: a Test impact edit has an owner ==="
assert_rule plan-test-impact-unit "Test impact row" "needs an edit" "a unit or a checklist line"

echo ""
echo "=== REQ-003 AC-3: the Pack Index row names the new triggers and adds no line ==="
ROW=$(grep -F 'references/plan-rules.md' "$PLAN" || true)
for term in "script state" "permission by reference" "contained process" "host-written input" "doc trigger" "Test impact row"; do
  assert_contains "$term" "$ROW" "REQ-003 AC-3: the row names $term"
done
PLAN_LINES=$(wc -l < "$PLAN" | tr -d ' ')
assert_equals "213" "$PLAN_LINES" "REQ-003 AC-3: the plan SKILL.md keeps 213 lines"

echo ""
echo "=== NFR-002: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/SKILL.md skills/ravintio-plan/references/plan-rules.md tests/test-0000889-req-001-003-plan-input-and-permission-rules.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
