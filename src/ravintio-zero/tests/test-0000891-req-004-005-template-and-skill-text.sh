#!/usr/bin/env bash
# Test: 0000891 req-004 and req-005 template-and-skill-text
# The build log template names the close rules. The implement skill states the exact marker form.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TEMPLATE="$ZERO_DIR/templates/build-log.template.md"

echo "=== REQ-004 AC-1: the template names both close rules ==="
CLOSE_COMMENT=$(awk '/<!-- Close rules/,/-->/' "$TEMPLATE")
assert_contains 'Complete: P<n>' "$CLOSE_COMMENT" "REQ-004 AC-1: the comment names the Complete line"
assert_contains 'Wall clock' "$CLOSE_COMMENT" "REQ-004 AC-1: the comment names the wall clock rule"
assert_contains 'one minute' "$CLOSE_COMMENT" "REQ-004 AC-1: the comment names the one minute limit"
assert_contains 'build-log-mark.mjs Close P<n>' "$CLOSE_COMMENT" "REQ-004 AC-1: the comment names the Close command"

echo "=== REQ-005 AC-1: the inline unit rule shows the exact form ==="
assert_rule implement-inline-unit '- RED: {unit} ({ISO-8601 timestamp})' '- GREEN: {unit} ({ISO-8601 timestamp})' 'indented line'

echo "=== REQ-005 AC-2: the check runs over the whole log at the end of P2 ==="
SKILL="$ZERO_DIR/skills/ravintio-implement/SKILL.md"
assert_contains 'At the end of P2, run `node ravintio-zero/scripts/build-log-check.mjs`' "$(cat "$SKILL")" "REQ-005 AC-2: the skill names the end of P2 check"

echo "=== REQ-005 AC-3: the skill size stays under the cap ==="
TOTAL=$(cat "$ZERO_DIR"/skills/*/SKILL.md | wc -l | tr -d ' ')
if [ "$TOTAL" -lt 1720 ]; then
  _pass_line "REQ-005 AC-3: the skills total $TOTAL lines, under 1720"
else
  _fail_line "REQ-005 AC-3: the skills total $TOTAL lines"; FAIL=$((FAIL+1))
fi

print_summary
