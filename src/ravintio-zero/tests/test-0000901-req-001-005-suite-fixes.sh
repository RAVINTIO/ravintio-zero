#!/usr/bin/env bash
# Feature 0000901-suite-fixes, REQ-001 to REQ-005: suites give the same result in a step worktree,
# alone, from either test tree, and under a system temp folder.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
source "$SCRIPT_DIR/helpers/assert.sh"

WORK="$(mktemp -d)"
require_workspace "$WORK"
# The system temp folder, found without TMPDIR, which the runner points elsewhere.
SYS_BASE="$(getconf DARWIN_USER_TEMP_DIR 2>/dev/null || dirname "$(env -u TMPDIR mktemp -u)")"
SYS="$(mktemp -d "${SYS_BASE%/}/ravintio-901-XXXXXX")"
require_workspace "$SYS"
PROBE_STEP="$REPO/.t/probe-0000901"
PROBE_LIVE="$REPO/probe-0000901.txt"
trap 'rm -rf "$WORK" "$SYS" "$PROBE_STEP" "$PROBE_LIVE"' EXIT
trap 'exit 1' TERM INT HUP

RENAME="$SCRIPT_DIR/test-0000031-req-001-rename.sh"
# The rename suite owns the retired name, so this suite reads it and never spells it.
OLD_NAME="$(sed -n 's/^OLD_NAME=//p' "$RENAME" | tr -d '"')"

echo "=== REQ-001: the rename suite and the step temp folder ==="
mkdir -p "$PROBE_STEP"
printf '%s\n' "$OLD_NAME" > "$PROBE_STEP/copy.txt"
assert_equals "0" "$(bash "$RENAME" >/dev/null 2>&1; echo $?)" "REQ-001 AC-1: a copy under .t passes"
rm -rf "$PROBE_STEP"
printf '%s\n' "$OLD_NAME" > "$PROBE_LIVE"
assert_equals "1" "$(bash "$RENAME" >/dev/null 2>&1; echo $?)" "REQ-001 AC-2: a live file still fails"
rm -f "$PROBE_LIVE"

echo "=== REQ-002: the handoff suite alone in a long temp folder ==="
LONG="$WORK/$(printf 'a%.0s' $(seq 110))"
mkdir -p "$LONG"
assert_equals "0" "$(env -u RAVINTIO_TEMP_PATH_LIMIT TMPDIR="$LONG" bash "$SCRIPT_DIR/test-0000493-req-001-003-handoff.sh" >/dev/null 2>&1; echo $?)" \
  "REQ-002 AC-1: passes with no path limit variable"

# suites_matching <dir> <pattern>: the suites of a folder that hold a matching line. A line that
# quotes the form as literal text, and this suite, do not count. Suites under regression/ sit one
# level deeper, where $SCRIPT_DIR/../.. is the pack folder and not the repo root.
suites_matching() {
  local f
  for f in "$1"/*.sh; do
    [ -f "$f" ] || continue
    [ "$(basename "$f")" = "$(basename "$0")" ] && continue
    [ -z "$(grep -v "^assert_" "$f" | grep -E -- "$2")" ] || printf '%s\n' "$(basename "$f")"
  done
  return 0
}
DEPTH='\$ZERO_DIR/\.\.|\$SCRIPT_DIR/\.\./\.\.'
CAP='\$LINES" -le [0-9]'

mkdir -p "$WORK/fixture"
printf 'REPO="$(cd "$ZERO_DIR/.." && pwd)"\n' > "$WORK/fixture/test-depth.sh"
printf '[ "$LINES" -le 25 ]\n' > "$WORK/fixture/test-cap.sh"

echo "=== REQ-003: suites find the repo root by git ==="
for tree in "$REPO/ravintio-zero/tests" "$REPO/src/ravintio-zero/tests"; do
  assert_equals "" "$(suites_matching "$tree" "$DEPTH")" "REQ-003 AC-1: no depth-based path in ${tree#"$REPO/"}"
done
assert_equals "test-depth.sh" "$(suites_matching "$WORK/fixture" "$DEPTH")" "REQ-003 AC-2: the guard names the file"

echo "=== REQ-004: one scan cap ==="
assert_equals "25" "${SCAN_LINE_CAP:-unset}" "REQ-004 AC-1: the helper holds the cap"
for tree in "$REPO/ravintio-zero/tests" "$REPO/src/ravintio-zero/tests"; do
  assert_equals "" "$(suites_matching "$tree" "$CAP")" "REQ-004 AC-1: no literal cap in ${tree#"$REPO/"}"
done
assert_equals "test-cap.sh" "$(suites_matching "$WORK/fixture" "$CAP")" "REQ-004 AC-2: the guard names the file"

echo "=== REQ-005: the worktree guard suite under system temp ==="
mkdir -p "$SYS/pack/hooks" "$SYS/pack/tests"
cp -R "$ZERO_DIR/hooks/enforcement" "$SYS/pack/hooks/enforcement"
cp "$SCRIPT_DIR/test-0000842-req-011-016-gate-write-worktree.mjs" "$SYS/pack/tests/"
git init -q "$SYS"
home_folders() { find "$HOME" -maxdepth 1 -name '.ravintio-gw842-*' | wc -l | tr -d ' '; }
BEFORE="$(home_folders)"
assert_equals "0" "$(env -u RAVINTIO_STEP_TMP node "$SYS/pack/tests/test-0000842-req-011-016-gate-write-worktree.mjs" >/dev/null 2>&1; echo $?)" \
  "REQ-005 AC-1: passes from a system temp folder"
assert_equals "$BEFORE" "$(home_folders)" "REQ-005 AC-2: no folder stays in the home folder"

print_summary
