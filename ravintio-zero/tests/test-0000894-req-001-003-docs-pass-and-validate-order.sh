#!/usr/bin/env bash
# Tests for feature 0000894 REQ-001 to REQ-003 and REQ-005 AC-3:
# the docs edit pass and the security review end before the full suite starts.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
VA="$ZERO_DIR/skills/ravintio-validate-and-accept/SKILL.md"
FAST="$(sed -n '/^### Fast batch/,/^At `standard`/p' "$VA")"

echo ""
echo "=== req-001 AC-1: P2 runs the docs edit pass before the suite ==="
assert_rule implement-full-suite-once "docs edit pass" "write docs before" "implement-docs.md"

echo ""
echo "=== req-001 AC-2: P3 runs the docs edit pass before the reuse check ==="
assert_rule p3-docs-edit-pass "before the reuse check"

echo ""
echo "=== req-002 AC-1 and AC-2: the pass runs the doc check and the doc suites ==="
assert_rule p3-docs-edit-pass "docs-check.mjs check" "suite that names"
assert_rule implement-docs-pass-before-suite "prose-check.mjs check --files" "docs-check.mjs check" "suite that names" "run-tests.sh" "Skipped: docs edit pass"

echo ""
echo "=== req-003 AC-1: the security review and its fixes end before a full run ==="
assert_rule p3-edits-before-suite "security review" "its fixes" "before a full run" "reuse check"

echo ""
echo "=== req-003 AC-2: the fast batch starts the suite after the review ==="
REVIEW_LINE="$(printf '%s\n' "$FAST" | grep -n 'security review' | head -1 | cut -d: -f1)"
SUITE_LINE="$(printf '%s\n' "$FAST" | grep -n 'full test suite' | head -1 | cut -d: -f1)"
assert_equals "yes" "$([ -n "$REVIEW_LINE" ] && [ -n "$SUITE_LINE" ] && [ "$SUITE_LINE" -gt "$REVIEW_LINE" ] && echo yes || echo no)" "the fast batch lists the review before the suite"
assert_contains "security review and its fixes end" "$FAST" "the fast batch starts the suite after the review"

echo ""
echo "=== req-003 AC-3: the wait rule keeps its terms ==="
assert_rule orc-p3-fast-suite-wait "end marker" "process id" "pgrep -f"

echo ""
echo "=== req-005 AC-3: the skills pass the command in single quotes ==="
assert_rule implement-full-suite-once "sh -c '{command}'"
assert_rule p3-clean-clone "sh -c '{command}'"
assert_not_contains 'sh -c "{' "$(rule_text implement-full-suite-once)" "implement leaves no double-quoted command"
assert_not_contains 'sh -c "{' "$(rule_text p3-clean-clone)" "validate leaves no double-quoted command"

print_summary
