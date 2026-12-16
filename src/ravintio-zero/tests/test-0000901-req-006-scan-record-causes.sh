#!/usr/bin/env bash
# Feature 0000901-suite-fixes, REQ-006: the test impact scan asks for a fixture made from the real
# template and one case for each path to a changed decision.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"
REF="$ZERO_DIR/skills/ravintio-plan/references/test-impact-causes.md"

echo "=== REQ-006 AC-1 and AC-2: the two causes ==="
assert_rule piv-cause-diff-reader "Record reader" "fixture from the real template"
assert_rule piv-cause-diff-reader "Changed decision" "each path that reaches it" "restart"

echo "=== REQ-006 AC-3: no new line ==="
SCAN=$(awk '/^## Test impact scan/{f=1;next} /^## /{f=0} f' "$PLAN"; cat "$REF")
LINES=$(printf '%s\n' "$SCAN" | grep -c . || true)
assert_equals "yes" "$([ "$LINES" -le "$SCAN_LINE_CAP" ] && echo yes || echo no)" "REQ-006 AC-3: the scan holds $LINES lines (cap $SCAN_LINE_CAP)"

print_summary
