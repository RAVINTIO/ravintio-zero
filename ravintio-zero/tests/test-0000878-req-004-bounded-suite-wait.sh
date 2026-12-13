#!/usr/bin/env bash
# Tests for feature 0000878-stop-lines-and-the-step-lifecycle, req-004: the validate skill names a
# bounded wait for a detached suite.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."

echo ""
echo "=== AC-1: the rule holds its key terms ==="
assert_rule p3-bounded-wait "limit" "detached suite" "Blocked:"

echo ""
echo "=== AC-2: the skill total stays under the cap ==="
TOTAL="$(cat "$ZERO_DIR"/skills/*/SKILL.md | wc -l | tr -d ' ')"
if [ "$TOTAL" -le 1720 ]; then
  echo "  PASS: AC-2: the skills hold $TOTAL of 1720 lines"
  PASS=$((PASS + 1))
else
  echo "  FAIL: AC-2: the skills hold $TOTAL lines, over the 1720 cap"
  FAIL=$((FAIL + 1))
fi

print_summary
