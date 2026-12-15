#!/usr/bin/env bash
# Tests for feature 0000897, req-004 and req-005: a numeric input gets two bounds and a case
# past each, and the test writer covers each Input Validation line or says why no case can.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

echo ""
echo "=== req-004 AC-1: the template asks for both bounds ==="
assert_rule piv-template-numeric-range "number or time" "lower bound" "upper bound"
assert_rule piv-template-input-condition "takes a number or time"

echo ""
echo "=== req-004 AC-2: the test writer goes past each bound ==="
assert_rule tw-numeric-bounds "one value past each bound"

echo ""
echo "=== req-005 AC-1: each validation line has a case or a note ==="
assert_rule tw-input-validation-cases 'each `Input Validation` line' "no case can observe" "comment that names the line"

print_summary
