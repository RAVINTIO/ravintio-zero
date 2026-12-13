#!/usr/bin/env bash
# Tests for feature 0000877 REQ-004: a plan records the free lines under the skill line cap.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN_SKILL="$ZERO_DIR/skills/ravintio-plan/SKILL.md"

echo ""
echo "=== req-004 AC-1: the rule holds its key terms ==="
assert_rule plan-skill-free-lines '1720' 'Free lines under the cap' 'Test impact' 'reference file'

echo ""
echo "=== req-004 AC-2: the Pack Index names the trigger and the skill gains no line ==="
ROW=$(grep -F 'references/plan-rules.md' "$PLAN_SKILL" | grep '^|')
assert_contains "edits a skill" "$ROW" "the plan-rules row names a unit that edits a skill"
PLAN_LINES=$(wc -l < "$PLAN_SKILL" | tr -d ' ')
assert_equals "yes" "$([ "$PLAN_LINES" -le 213 ] && echo yes || echo no)" "plan SKILL.md holds $PLAN_LINES lines, at most 213"

print_summary
