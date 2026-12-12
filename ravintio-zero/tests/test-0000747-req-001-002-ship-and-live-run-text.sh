#!/usr/bin/env bash
# Tests for feature 0000747: ship indexes ADRs before its docs check (req-001),
# and a live-run stop names a proof output (req-002).

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SHIP="$SCRIPT_DIR/../skills/ravintio-ship/SKILL.md"

# The line number of a rule anchor or a heading in the ship skill.
line_of() { grep -n -- "$1" "$SHIP" | head -1 | cut -d: -f1; }
before() { [ -n "$1" ] && [ -n "$2" ] && [ "$1" -lt "$2" ] && echo yes || echo no; }

STEP3="$(line_of '^### Step 3')"
STEP4="$(line_of '^### Step 4')"
ADRS="$(line_of 'rule: shp-archive-adrs ')"
CHECK="$(line_of 'rule: docs-ship-check ')"

echo "=== REQ-001 AC-1: the ADR index comes before the docs check ==="
assert_equals "yes" "$(before "$STEP3" "$ADRS")" "req-001 AC-1: the ADR rule sits after the Step 3 heading"
assert_equals "yes" "$(before "$ADRS" "$CHECK")" "req-001 AC-1: the ADR rule comes before the docs check"
assert_equals "yes" "$(before "$CHECK" "$STEP4")" "req-001 AC-1: the docs check stays in Step 3"
assert_rule shp-archive-adrs 'status `accepted`' 'docs/decisions-index.md' 'Commit' 'before the docs check'

echo "=== REQ-002 AC-1: a live-run stop names and reads a proof output ==="
assert_rule p3-live-run-output "live-run stop" "one output of the work under test" "exit code is not" "before you log the stop as passed" "Resolved:"

print_summary
