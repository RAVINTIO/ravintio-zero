#!/usr/bin/env bash
# Test: 0000746 req-002
# build-log-check.mjs --unit runs check 7 for one unit, and the implement skill runs it after each Done line.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CHECK="$ZERO_DIR/scripts/build-log-check.mjs"

TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT
run_unit() { OUT=$(node "$CHECK" --unit "$@" 2>&1); CODE=$?; }

echo "=== REQ-002 AC-1: an inline Done with no RED line fails ==="
cat > "$TMP/bad.md" <<'LOG'
# Log

### P2: Implement

- GREEN: U1 (2026-11-29T10:01:00Z)
- Done: U1 (code, inline, none, 2026-11-29T10:02:00Z)
LOG
run_unit U1 "$TMP/bad.md"
assert_equals "1" "$CODE" "REQ-002 AC-1: the unit mode exits 1"
assert_contains 'Unit U1: inline "Done:" line has no "RED: U1" line' "$OUT" "REQ-002 AC-1: names the unit and the missing RED line"

echo "=== REQ-002 AC-1: a unit with no Done line fails ==="
run_unit U9 "$TMP/bad.md"
assert_equals "1" "$CODE" "REQ-002 AC-1: an unknown unit exits 1"
assert_contains 'Unit U9: no "Done:" line' "$OUT" "REQ-002 AC-1: names the unit and the missing Done line"

echo "=== REQ-002 AC-1: a Done line inside a code fence does not count ==="
cat > "$TMP/fence.md" <<'LOG'
# Log

### P2: Implement

- RED: U8 (2026-11-29T10:00:00Z)
- GREEN: U8 (2026-11-29T10:01:00Z)

```
- Done: U8 (code, inline, none, 2026-11-29T10:02:00Z)
```
LOG
run_unit U8 "$TMP/fence.md"
assert_equals "1" "$CODE" "REQ-002 AC-1: a fenced Done line exits 1"
assert_contains 'Unit U8: no "Done:" line' "$OUT" "REQ-002 AC-1: reports the fenced unit as without a Done line"

echo "=== REQ-002 AC-1: a missing unit name is a usage error ==="
OUT=$(node "$CHECK" --unit 2>&1); CODE=$?
assert_equals "2" "$CODE" "REQ-002 AC-1: --unit with no name exits 2"

echo "=== REQ-002 AC-2: a good unit passes during P2 ==="
mkdir -p "$TMP/work/plan/current"
cat > "$TMP/work/plan/current/build-log.md" <<'LOG'
# Log

### P2: Implement

- RED: U1 (2026-11-29T10:00:00Z)
- GREEN: U1 (2026-11-29T10:01:00Z)
- Done: U1 (code, inline, none, 2026-11-29T10:02:00Z)
- Done: U10 (code, inline, none, 2026-11-29T10:03:00Z)
LOG
run_unit U1 "$TMP/work/plan/current/build-log.md"
assert_equals "0" "$CODE" "REQ-002 AC-2: the good unit exits 0"
assert_contains "build-log-check: unit clean" "$OUT" "REQ-002 AC-2: prints unit clean"
assert_not_contains "U10" "$OUT" "REQ-002 AC-2: names no other unit"
assert_not_contains "P3" "$OUT" "REQ-002 AC-2: reports no missing P3 block"
assert_not_contains "P4" "$OUT" "REQ-002 AC-2: reports no missing P4 block"

run_unit U10 "$TMP/work/plan/current/build-log.md"
assert_equals "1" "$CODE" "REQ-002 AC-2: the bad unit in the same log exits 1"
assert_contains 'Unit U10: inline "Done:" line has no "RED: U10" line' "$OUT" "REQ-002 AC-2: names the bad unit"

echo "=== REQ-002 AC-2: the default log path is plan/current/build-log.md ==="
OUT=$(cd "$TMP/work" && node "$CHECK" --unit U1 2>&1); CODE=$?
assert_equals "0" "$CODE" "REQ-002 AC-2: the default path exits 0"
assert_contains "build-log-check: unit clean" "$OUT" "REQ-002 AC-2: the default path prints unit clean"

echo "=== REQ-002 AC-2: a unit name with spaces and dots matches exactly ==="
cat > "$TMP/names.md" <<'LOG'
# Log

### P2: Implement

- RED: docs v1.2 (docs, 2026-11-29T10:00:00Z)
- GREEN: docs v1.2 (docs, 2026-11-29T10:01:00Z)
- Done: docs v1.2 (docs, primary, none, 2026-11-29T10:02:00Z)
- Done: docs v1x2 (docs, primary, none, 2026-11-29T10:03:00Z)
LOG
run_unit "docs v1.2" "$TMP/names.md"
assert_equals "0" "$CODE" "REQ-002 AC-2: the unit 'docs v1.2' exits 0"
assert_contains "build-log-check: unit clean" "$OUT" "REQ-002 AC-2: the unit 'docs v1.2' prints unit clean"
assert_not_contains "docs v1x2" "$OUT" "REQ-002 AC-2: a dot in the name matches only a dot"

echo "=== REQ-002 AC-3: the implement skill runs the unit check ==="
assert_rule implement-unit-check 'build-log-check.mjs --unit {unit}' 'Done:' 'next unit'

print_summary
