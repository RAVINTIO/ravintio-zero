#!/usr/bin/env bash
# Tests for feature 0000898-chart-checks, req-001 to req-004: the roadmap standards hold four
# chart checks. They cover a path in an answer, an added key, a Go package, and a forced doc edit.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

echo ""
echo "=== REQ-001: Chart opens each path in an answer ==="
assert_rule rm-decisions-path-check "file path" "opens the file" "cited content" "records the match"

echo ""
echo "=== REQ-002: Chart lists each clash with an existing binding ==="
assert_rule rm-chart-binding-check "key, shortcut, flag, or command name" "greps the product" "each clash" "pick a name"

echo ""
echo "=== REQ-003: Chart lists each module that go.sum lacks ==="
assert_rule rm-dependency-module-check "go list -deps" "go.sum" "its own row" "strikes the package"

echo ""
echo "=== REQ-004: Chart reads the doc globs when it sets lanes ==="
assert_rule rm-lanes-doc-globs "update_when" "docs/manifest/" "one lane"

echo ""
echo "=== The two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in standards/roadmap-standards.md tests/test-0000898-req-001-004-chart-checks.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
