#!/usr/bin/env bash
# Tests for feature 0000895, req-004:
# baseline-failures.mjs records the baseline from a CI log, where each line
# starts with an ISO-8601 timestamp.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SCRIPT="$ZERO_DIR/scripts/baseline-failures.mjs"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
trap 'exit 129' HUP

STAMP="2026-12-15T10:00:00.1234567Z"

echo ""
echo "=== req-004 AC-1: a timestamped CI log records its failed suite ==="
{
  echo "$STAMP Running the pack suites"
  echo "$STAMP Feature suites:    5 passed, 1 failed."
  echo "$STAMP Failed suites:"
  echo "$STAMP   test-a.sh"
} > "$WORK/ci.txt"
BASE="$WORK/plan/current/baseline-failures.md"
node "$SCRIPT" record "$WORK/ci.txt" --file "$BASE" >/dev/null 2>&1; RC=$?
assert_equals "0" "$RC" "req-004 AC-1: record exits 0"
assert_contains "test-a.sh" "$(cat "$BASE" 2>/dev/null)" "req-004 AC-1: the baseline lists the suite"

echo ""
echo "=== req-004 AC-2: a timestamped log with no totals line stays refused ==="
{
  echo "$STAMP Failed suites:"
  echo "$STAMP   test-a.sh"
} > "$WORK/unfinished.txt"
UNF="$WORK/unfinished/baseline-failures.md"
node "$SCRIPT" record "$WORK/unfinished.txt" --file "$UNF" >/dev/null 2>&1; RC=$?
assert_equals "2" "$RC" "req-004 AC-2: record exits 2"
assert_equals "no" "$([ -e "$UNF" ] && echo yes || echo no)" "req-004 AC-2: no file written"

echo ""
echo "=== req-004: check reads a timestamped log against the baseline ==="
OUT="$(node "$SCRIPT" check "$WORK/ci.txt" --file "$BASE" 2>&1)"; RC=$?
assert_equals "0" "$RC" "req-004: check exits 0 for the inherited suite"
assert_contains "inherited: test-a.sh" "$OUT" "req-004: check lists the inherited suite"

print_summary
