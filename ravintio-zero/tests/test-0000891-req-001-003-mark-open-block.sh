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

print_summary
