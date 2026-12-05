#!/usr/bin/env bash
# Tests for feature 0000743-implement-preflight-and-linters.
#
# req-001: the implement skill runs the test pre-flight after a new test file.
# req-002: the implement skill lints before each unit commit, and the design
# template asks for the lint and format commands.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/p2-checks.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo "=== req-001 AC-1: the skill holds the pre-flight rule ==="
assert_rule implement-test-preflight 'tests/' 'RAVINTIO_TEST_QUIET=1' 'RAVINTIO_PREFLIGHT_ONLY=1' 'ravintio-zero/tests/run-tests.sh' 'Undiscovered file' 'before the commit'

echo "=== req-001 AC-2: the named command works ==="
mkdir -p "$TMP/tests"
cp "$SCRIPT_DIR/run-tests.sh" "$TMP/tests/"
cp -R "$SCRIPT_DIR/helpers" "$TMP/tests/helpers"
CLEAN=$(RAVINTIO_TEST_QUIET=1 RAVINTIO_PREFLIGHT_ONLY=1 bash "$TMP/tests/run-tests.sh" 2>&1); CLEAN_CODE=$?
assert_equals "0" "$CLEAN_CODE" "a tree of known files passes the pre-flight"
echo "# stray" > "$TMP/tests/helpers/stray-helper.sh"
STRAY=$(RAVINTIO_TEST_QUIET=1 RAVINTIO_PREFLIGHT_ONLY=1 bash "$TMP/tests/run-tests.sh" 2>&1); STRAY_CODE=$?
assert_equals "1" "$STRAY_CODE" "a stray file fails the pre-flight"
assert_contains "Undiscovered file: helpers/stray-helper.sh" "$STRAY" "the pre-flight names the stray file"

echo "=== req-002 AC-1: the skill holds the lint rule ==="
assert_rule implement-lint-before-commit 'stack declaration' 'each unit commit' 'Lint: {unit}: {command}: clean' 'none declared' 'prose-check.mjs check' 'pack-facts.mjs --check' 'sync-installed.mjs --check'

echo "=== req-002 AC-2: the design template asks for the commands ==="
SECTION=$(awk '/^## Engineering Layer/{f=1; next} /^## /{f=0} f' "$ZERO_DIR/templates/design.template.md")
assert_contains "- Lint and format:" "$SECTION" "the Engineering Layer holds a Lint and format line"

echo "=== req-002 AC-3: the size cap holds ==="
TOTAL=$(cat "$ZERO_DIR"/skills/*/SKILL.md | wc -l | tr -d ' ')
assert_equals "yes" "$([ "$TOTAL" -le 1720 ] && echo yes || echo no)" "skill text $TOTAL <= 1720"

print_summary
