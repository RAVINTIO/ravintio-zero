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

print_summary
