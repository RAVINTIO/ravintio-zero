#!/usr/bin/env bash
# Test: 0000891 req-001 to req-003 mark-open-block
# build-log-mark.mjs writes each marker at the end of the open phase block,
# writes the In progress, Tests run, and Rework kinds, and closes a phase block.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
MARK="$ZERO_DIR/scripts/build-log-mark.mjs"
CHECK="$ZERO_DIR/scripts/build-log-check.mjs"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

line_of() { grep -n -m1 -- "$1" "$2" | cut -d: -f1; }
run_mark() { OUT=$(node "$MARK" "$@" 2>&1); CODE=$?; }

# A log with a closed P1 block, an open P2 block, and a Summary.
make_log() {
  cat > "$1" <<'EOF'
# Log

### P1: Plan

| Field | Value |
|-------|-------|
| Start | `2026-12-13T03:00:00Z` |
| End | `2026-12-13T03:10:00Z` |
| Wall clock | `10` |
- Complete: P1 (2026-12-13T03:10:00Z)

### P2: Implement

| Field | Value |
|-------|-------|
| Start | `2026-12-13T03:10:00Z` |
| End | `{{timestamp}}` |
| Wall clock | `{{minutes}}` |

### P3: Validate and Accept

| Field | Value |
|-------|-------|
| Start | `2026-12-13T03:20:00Z` |
| End | `2026-12-13T03:30:00Z` |
| Wall clock | `10` |
- Complete: P3 (2026-12-13T03:30:00Z)

---

## Summary (filled at ship, P4)

| m | v |
EOF
}

echo "=== REQ-001 AC-1: the open block wins ==="
make_log "$TMP/a.md"
run_mark RED U1 --log "$TMP/a.md"
assert_equals "0" "$CODE" "REQ-001 AC-1: RED exits 0"
RED=$(line_of '^- RED: U1' "$TMP/a.md")
P2=$(line_of '^### P2' "$TMP/a.md")
P3=$(line_of '^### P3' "$TMP/a.md")
if [ -n "$RED" ] && [ "$RED" -gt "$P2" ] && [ "$RED" -lt "$P3" ]; then
  _pass_line "REQ-001 AC-1: the RED line sits inside the P2 block"
else
  _fail_line "REQ-001 AC-1: the RED line sits inside the P2 block"; FAIL=$((FAIL+1))
fi

echo "=== REQ-001 AC-2: no open block ==="
cat > "$TMP/b.md" <<'EOF'
# Log

### P1: Plan

| Field | Value |
|-------|-------|
- Complete: P1 (2026-12-13T03:10:00Z)

---

## Summary

| m | v |
EOF
run_mark RED U2 --log "$TMP/b.md"
RED=$(line_of '^- RED: U2' "$TMP/b.md")
DIV=$(line_of '^---$' "$TMP/b.md")
if [ -n "$RED" ] && [ "$RED" -lt "$DIV" ]; then
  _pass_line "REQ-001 AC-2: the line lands above the Summary divider"
else
  _fail_line "REQ-001 AC-2: the line lands above the Summary divider"; FAIL=$((FAIL+1))
fi

echo "=== REQ-001 AC-3: no Summary heading ==="
printf '# Log\n\n### P2: Implement\n\n| a | b |\n' > "$TMP/c.md"
run_mark GREEN U3 --log "$TMP/c.md"
if tail -1 "$TMP/c.md" | grep '^- GREEN: U3' >/dev/null; then
  _pass_line "REQ-001 AC-3: the line ends the P2 block"
else
  _fail_line "REQ-001 AC-3: the line ends the P2 block"; FAIL=$((FAIL+1))
fi

echo "=== REQ-002 AC-1: each new kind writes its line ==="
make_log "$TMP/k.md"
TIME_RE='[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z'
run_mark in-progress "U7 thing" --log "$TMP/k.md"
assert_equals "0" "$CODE" "REQ-002 AC-1: In progress exits 0"
run_mark tests-run "REQ-001: test-a.sh" --log "$TMP/k.md"
assert_equals "0" "$CODE" "REQ-002 AC-1: Tests run exits 0"
run_mark rework "REQ-001: the first try failed" --log "$TMP/k.md"
assert_equals "0" "$CODE" "REQ-002 AC-1: Rework exits 0"
P2=$(line_of '^### P2' "$TMP/k.md")
P3=$(line_of '^### P3' "$TMP/k.md")
IP=$(line_of '^- In progress: U7 thing (' "$TMP/k.md")
TR=$(line_of '^- Tests run: REQ-001: test-a.sh (' "$TMP/k.md")
RW=$(line_of '^- Rework: REQ-001: the first try failed (' "$TMP/k.md")
if [ -n "$IP" ] && [ -n "$TR" ] && [ -n "$RW" ] && [ "$P2" -lt "$IP" ] && [ "$IP" -lt "$TR" ] && [ "$TR" -lt "$RW" ] && [ "$RW" -lt "$P3" ]; then
  _pass_line "REQ-002 AC-1: the three lines sit in the P2 block in call order"
else
  _fail_line "REQ-002 AC-1: the three lines sit in the P2 block in call order"; FAIL=$((FAIL+1))
fi
if grep -E "^- In progress: U7 thing \($TIME_RE\)$" "$TMP/k.md" >/dev/null; then
  _pass_line "REQ-002 AC-1: the line ends in a clock time"
else
  _fail_line "REQ-002 AC-1: the line ends in a clock time"; FAIL=$((FAIL+1))
fi

echo "=== REQ-002 AC-2: missing text refuses ==="
make_log "$TMP/m.md"
BEFORE=$(cksum < "$TMP/m.md")
run_mark tests-run --log "$TMP/m.md"
assert_equals "2" "$CODE" "REQ-002 AC-2: Tests run with no text exits 2"
assert_equals "$BEFORE" "$(cksum < "$TMP/m.md")" "REQ-002 AC-2: the log keeps its content"

echo "=== REQ-002 AC-3: the check accepts the lines ==="
make_log "$TMP/u.md"
run_mark RED U8 --log "$TMP/u.md"
run_mark GREEN U8 --log "$TMP/u.md"
run_mark in-progress U8 --log "$TMP/u.md"
run_mark Done U8 --class code --tier inline --effort none --log "$TMP/u.md"
OUT=$(node "$CHECK" --unit U8 "$TMP/u.md" 2>&1)
if printf '%s' "$OUT" | grep -q "unit clean"; then
  _pass_line "REQ-002 AC-3: the unit check reports clean"
else
  _fail_line "REQ-002 AC-3: the unit check reports clean: $OUT"; FAIL=$((FAIL+1))
fi

print_summary
