#!/usr/bin/env bash
# Test: 0000842 req-010 docs-unit-red
# A docs unit logs RED only after a check fails. The implement skill names the rule,
# build-log-check.mjs flags a RED line with a no-failure note, and a Skipped RED line
# stands in for the RED line of its unit.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CHECK="$ZERO_DIR/scripts/build-log-check.mjs"
MARK="$ZERO_DIR/scripts/build-log-mark.mjs"

TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/test-0000842-req-010.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT
run_check() { OUT=$(node "$CHECK" "$1" 2>&1); CODE=$?; }

echo "=== AC-1: the implement skill names the docs RED rule ==="
assert_rule implement-docs-red "docs unit" "RED:" "must fail" "Skipped: RED" "{reason}"
assert_rule dispatch-docs-markers "Skipped: RED" "no check can fail"

echo "=== AC-2: a no-failure note after RED fails the check ==="
cat > "$TMP/note.md" <<'LOG'
# Log

### P2: Implement

- RED: living-docs (docs, 2026-12-09T05:00:00Z)
- Note: living-docs has no executable check
- GREEN: living-docs (docs, 2026-12-09T05:01:00Z)
LOG
run_check "$TMP/note.md"
assert_equals "1" "$CODE" "AC-2: the check exits 1"
assert_contains "living-docs" "$OUT" "AC-2: the finding names the unit"
assert_contains "no-failure note" "$OUT" "AC-2: the finding names the cause"

cat > "$TMP/note2.md" <<'LOG'
# Log

### P2: Implement

- RED: living-docs (docs, 2026-12-09T05:00:00Z)
- Note: No Check Failed before the edit
LOG
run_check "$TMP/note2.md"
assert_contains "Unit living-docs: " "$OUT" "AC-2: the second phrase matches without case"

cat > "$TMP/clean.md" <<'LOG'
# Log

### P2: Implement

- RED: living-docs (docs, 2026-12-09T05:00:00Z)
- GREEN: living-docs (docs, 2026-12-09T05:01:00Z)
- Note: other-unit has no executable check
LOG
run_check "$TMP/clean.md"
assert_not_contains "Unit living-docs" "$OUT" "AC-2: a note after the next marker raises no finding"

echo "=== AC-3: a skipped RED passes ==="
cat > "$TMP/skip.md" <<'LOG'
# Log

### P2: Implement

- Skipped: RED living-docs (no check can fail)
- GREEN: living-docs (docs, 2026-12-09T05:01:00Z)
- Done: living-docs (docs, cheaper, low, 2026-12-09T05:02:00Z)
LOG
run_check "$TMP/skip.md"
assert_not_contains "Unit living-docs" "$OUT" "AC-3: no finding names the unit"

echo "=== AC-3: a skipped RED does not cover another unit ==="
cat > "$TMP/other.md" <<'LOG'
# Log

### P2: Implement

- Skipped: RED living-docs (no check can fail)
- GREEN: other-docs (docs, 2026-12-09T05:01:00Z)
LOG
run_check "$TMP/other.md"
assert_contains 'Unit other-docs: "GREEN: other-docs" has no earlier "RED: other-docs" line' "$OUT" "AC-3: another unit still needs its own RED"

echo "=== AC-3: build-log-mark accepts Done after a skipped RED ==="
cat > "$TMP/mark.md" <<'LOG'
# Log

### P2: Implement

- Skipped: RED living-docs (no check can fail)
- GREEN: living-docs (docs, 2026-12-09T05:01:00Z)
LOG
OUT=$(node "$MARK" Done living-docs --class docs --tier cheaper --effort low --log "$TMP/mark.md" 2>&1); CODE=$?
assert_equals "0" "$CODE" "AC-3: the script accepts the Done line"
assert_contains "Done: living-docs (docs, cheaper, low," "$(cat "$TMP/mark.md")" "AC-3: the Done line is in the log"
cat > "$TMP/mark2.md" <<'LOG'
# Log

### P2: Implement

- GREEN: living-docs (docs, 2026-12-09T05:01:00Z)
LOG
OUT=$(node "$MARK" Done living-docs --class docs --tier cheaper --effort low --log "$TMP/mark2.md" 2>&1); CODE=$?
assert_equals "2" "$CODE" "AC-3: the script still refuses a Done line with no RED"

print_summary
