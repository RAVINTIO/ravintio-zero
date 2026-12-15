#!/usr/bin/env bash
# Tests for feature 0000895, req-002 and req-003:
# check 15 ties Run mode and Run speed lines to their run files, and
# check 16 reads the format of a Suite run line.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
CHECK="$ZERO_DIR/scripts/build-log-check.mjs"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
trap 'exit 129' HUP

run_check() { OUT=$(node "$CHECK" "$1" 2>&1); CODE=$?; }

# make_root NAME LINE...: a project folder with plan/current/build-log.md.
make_root() {
  local root="$TMP/$1"
  shift
  mkdir -p "$root/plan/current"
  printf '# Build Log\n\n### P0: Discovery\n\n| Field | Value |\n|-------|-------|\n| Start | `2026-12-15T10:00:00Z` |\n| End | `2026-12-15T10:05:00Z` |\n| Wall clock | `5` |\n\n' > "$root/plan/current/build-log.md"
  for line in "$@"; do printf -- '%s\n' "$line" >> "$root/plan/current/build-log.md"; done
}

echo ""
echo "=== req-002 AC-1: a Run mode line with no run file fails ==="
make_root a "- Run mode: autonomous (2026-12-15T10:01:00Z, initiative step)"
run_check "$TMP/a/plan/current/build-log.md"
assert_contains "plan/.run-mode" "$OUT" "req-002 AC-1: the finding names plan/.run-mode"
assert_equals "1" "$CODE" "req-002 AC-1: the check exits 1"

echo ""
echo "=== req-002 AC-2: a Run speed line with no run file fails ==="
make_root b "- Run speed: standard (2026-12-15T10:01:00Z, initiative step)"
run_check "$TMP/b/plan/current/build-log.md"
assert_contains "plan/.run-speed" "$OUT" "req-002 AC-2: the finding names plan/.run-speed"

echo ""
echo "=== req-002 AC-3: both files present, or a log elsewhere, gives no finding ==="
make_root c "- Run mode: autonomous (2026-12-15T10:01:00Z, initiative step)" "- Run speed: standard (2026-12-15T10:01:00Z, initiative step)"
echo autonomous > "$TMP/c/plan/.run-mode"
echo standard > "$TMP/c/plan/.run-speed"
run_check "$TMP/c/plan/current/build-log.md"
assert_not_contains "Run file missing" "$OUT" "req-002 AC-3: no run file finding when both files exist"
make_root d "- Run mode: autonomous (2026-12-15T10:01:00Z, initiative step)"
mkdir -p "$TMP/elsewhere"
cp "$TMP/d/plan/current/build-log.md" "$TMP/elsewhere/build-log.md"
run_check "$TMP/elsewhere/build-log.md"
assert_not_contains "Run file missing" "$OUT" "req-002 AC-3: a log outside plan/current is skipped"

echo ""
echo "=== req-003 AC-2: a malformed Suite run line fails ==="
make_root e "- Suite run: baseline ended soon"
run_check "$TMP/e/plan/current/build-log.md"
assert_contains "Suite run" "$OUT" "req-003 AC-2: the finding names the Suite run line"
assert_contains "baseline ended soon" "$OUT" "req-003 AC-2: the finding quotes the line"

echo ""
echo "=== req-003 AC-3: a well-formed Suite run line passes ==="
make_root f "- Suite run: P3 ended (2026-12-15T18:30:00Z, 99 minutes)" "- Suite run: baseline ended (2026-12-15T18:30:00Z, 28 minutes)"
run_check "$TMP/f/plan/current/build-log.md"
assert_not_contains "Suite run line" "$OUT" "req-003 AC-3: no finding for well-formed lines"

print_summary
