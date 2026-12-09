#!/usr/bin/env bash
# Tests for feature 0000842-docs-current-guards-cover-writes, req-006.
# The architecture overview reads as the current state and names each rule of this feature.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
DOC="$ROOT/docs/architecture-overview.md"
TEXT="$(cat "$DOC")"

echo ""
echo "=== REQ-006 AC-1: the overview passes the docs check ==="
if node "$ROOT/ravintio-zero/scripts/docs-check.mjs" check >/dev/null 2>&1; then
  echo "  PASS: docs-check exits 0"; PASS=$((PASS + 1))
else
  echo "  FAIL: docs-check exits non-zero"; FAIL=$((FAIL + 1))
fi

echo ""
echo "=== REQ-006 AC-2: no history word outside code spans ==="
STRIPPED="$(sed 's/`[^`]*`//g' "$DOC")"
# "once" also means "one time" in current-state prose, so the suite checks the history uses.
for w in "that once" "once failed" "once described" "used to" "no longer" "formerly"; do
  assert_not_contains "$w" "$STRIPPED" "no \"$w\" in the overview"
done

echo ""
echo "=== REQ-006 AC-3: the overview names each new rule ==="
assert_contains "Worktree rule" "$TEXT" "names the gate-write worktree rule"
assert_contains "Delivery." "$TEXT" "names the delivery docs check"
assert_contains "archive-check.mjs" "$TEXT" "names the archive commit check"
assert_contains "limits.paragraph_words" "$TEXT" "names the paragraph limit"
assert_contains "About page." "$TEXT" "names the about page fields"

print_summary
