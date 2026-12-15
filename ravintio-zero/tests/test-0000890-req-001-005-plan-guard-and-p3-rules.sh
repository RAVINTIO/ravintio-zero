#!/usr/bin/env bash
# Tests for feature 0000890-plan-rules-for-guards-and-p3-runs, req-001 to req-005:
# the plan skill names the P3 run method, the text forms of a free-text guard, the input
# source of a guard, the names that a workflow edit adds, and the code that draws a UI
# message. The plan SKILL.md adds no line.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"

echo ""
echo "=== REQ-001 AC-1, AC-2: the plan names the P3 run method ==="
assert_rule plan-p3-run-method "driving script" "P3 run method" "suite case" "Component Paths" "gate-write" "scratch script"

echo ""
echo "=== REQ-002 AC-1, AC-2: a free-text guard lists its text forms ==="
assert_rule plan-guard-text-forms "free text" "Bypass forms" "Markdown marks" "extra or missing spaces" "letter case" "changed prefix" "one acceptance criterion for each"

echo ""
echo "=== REQ-002 AC-3: the existing bypass rules hold ==="
assert_rule plan-guard-bypass-list "Bypass forms" "one acceptance criterion for each form"
assert_rule plan-guard-bypass-separators "command tokenizer" "heredoc"

echo ""
echo "=== REQ-003 AC-1 to AC-3: a guard lists where it reads each input ==="
assert_rule plan-guard-input-source "reads each input" "from a commit" "working tree" "Bypass forms" "deleted file" "becomes a link" "one acceptance criterion"

echo ""
echo "=== REQ-004 AC-1, AC-2: a workflow edit greps the tests for each added name ==="
assert_rule piv-cause-workflow-job "ravintio.yml" "file name" "script name" "variable name" "ravintio-zero/tests/" "each added name"

echo ""
echo "=== REQ-005 AC-1: a named UI message gets a read of its code ==="
assert_rule plan-ui-message-read "names a message" "screen state" "hide the message" "Branch-point reads"

echo ""
echo "=== REQ-005 AC-2, AC-3: the Pack Index row names the triggers and adds no line ==="
ROW=$(grep -F 'references/plan-rules.md' "$PLAN" || true)
for term in "P3 run" "free text" "working tree read" "UI message" "edits a skill" "Test impact row"; do
  assert_contains "$term" "$ROW" "REQ-005 AC-2: the row names $term"
done
PLAN_LINES=$(wc -l < "$PLAN" | tr -d ' ')
assert_equals "213" "$PLAN_LINES" "REQ-005 AC-3: the plan SKILL.md keeps 213 lines"

echo ""
echo "=== NFR-002: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/SKILL.md skills/ravintio-plan/references/plan-rules.md skills/ravintio-plan/references/test-impact-causes.md tests/test-0000890-req-001-005-plan-guard-and-p3-rules.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
