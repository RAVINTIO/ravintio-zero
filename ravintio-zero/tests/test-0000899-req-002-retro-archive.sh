#!/usr/bin/env bash
# Tests for feature 0000899 REQ-002: with no flag and no active chart,
# initiative-retro-check.mjs reads the newest delivered archived chart.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

CHECK="$SCRIPT_DIR/../scripts/initiative-retro-check.mjs"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

chart() {
  mkdir -p "$WORK/plan/_archive/$1"
  printf -- '---\nstatus: "%s"\n---\n\n## Steps\n\n| Step | Feature id |\n|---|---|\n| 1 | %s |\n' "$2" "$3" > "$WORK/plan/_archive/$1/initiative.md"
}

echo "=== AC-2: no chart at all ==="
OUT="$(cd "$WORK" && node "$CHECK" 2>&1)"; CODE=$?
assert_equals "2" "$CODE" "AC-2: exits 2"
assert_contains "the initiative file is missing" "$OUT" "AC-2: names the missing file"

echo "=== AC-1: the newest delivered chart ==="
chart 0000009-old-initiative-2026-01-01 delivered 0000010-old-step
chart 0000002-new-initiative-2026-02-01 delivered 0000020-new-step
chart 0000030-blocked-initiative-2026-03-01 blocked 0000030-blocked-step
OUT="$(cd "$WORK" && node "$CHECK" 2>&1)"; CODE=$?
assert_equals "1" "$CODE" "AC-1: exits 1 on a step with no record"
assert_contains "0000020-new-step" "$OUT" "AC-1: lists the newest delivered step"
assert_not_contains "0000010-old-step" "$OUT" "AC-1: ignores an older chart"
assert_not_contains "0000030-blocked-step" "$OUT" "AC-1: ignores a chart not delivered"

echo "=== delivery names the flag ==="
assert_rule rm-delivery-steps "initiative-retro-check.mjs --initiative"

print_summary
