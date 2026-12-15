#!/usr/bin/env bash
# Tests for feature 0000886-guard-advice-and-hook-false-positives, REQ-002:
# scratch-repo.sh builds a throwaway repo under the suite scratch folder and refuses
# any other target or file name.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/git-isolation.sh"

HELPER="$SCRIPT_DIR/helpers/scratch-repo.sh"
SCRATCH="$(mktemp -d "${TMPDIR:-/tmp}/ravintio-0000886-XXXXXX")"
require_workspace "$SCRATCH"
OUTSIDE="$(mktemp -d "${TMPDIR:-/tmp}/ravintio-0000886-out-XXXXXX")"
require_workspace "$OUTSIDE"
trap 'rm -rf "$SCRATCH" "$OUTSIDE"' EXIT
exit_on_signal
isolate_git_env
trap 'rm -rf "$SCRATCH" "$OUTSIDE"; remove_git_isolation' EXIT

# run_helper <args...> runs the helper with the scratch folder as the only allowed root.
run_helper() {
  RAVINTIO_STEP_TMP="$SCRATCH" bash "$HELPER" "$@" >/dev/null 2>&1
}

echo ""
echo "=== REQ-002 AC-1: the helper builds a repo ==="
run_helper "$SCRATCH/repo-a" "a.txt" "sub/b.txt"
assert_equals "0" "$?" "REQ-002 AC-1: the helper exits 0"
assert_equals "1" "$(git -C "$SCRATCH/repo-a" rev-list --count HEAD 2>/dev/null)" "REQ-002 AC-1: one commit"
assert_equals "a.txt
sub/b.txt" "$(git -C "$SCRATCH/repo-a" ls-files)" "REQ-002 AC-1: the commit lists both files"

echo ""
echo "=== REQ-002 AC-2: the helper refuses a bad target ==="
run_helper "$OUTSIDE/repo-b" "a.txt"
assert_equals "2" "$?" "REQ-002 AC-2: a folder outside the scratch root exits 2"
assert_equals "no" "$([ -e "$OUTSIDE/repo-b" ] && echo yes || echo no)" "REQ-002 AC-2: nothing written outside"
mkdir "$SCRATCH/busy" && echo x > "$SCRATCH/busy/keep.txt"
run_helper "$SCRATCH/busy" "a.txt"
assert_equals "2" "$?" "REQ-002 AC-2: a non-empty folder exits 2"
assert_equals "keep.txt" "$(ls "$SCRATCH/busy")" "REQ-002 AC-2: the non-empty folder is unchanged"
run_helper "relative-dir" "a.txt"
assert_equals "2" "$?" "REQ-002 AC-2: a relative folder exits 2"
run_helper "$SCRATCH/../escape" "a.txt"
assert_equals "2" "$?" "REQ-002 AC-2: a folder with .. exits 2"

echo ""
echo "=== REQ-002 AC-3: the helper refuses a bad file name ==="
run_helper "$SCRATCH/repo-c" "../x.txt"
assert_equals "2" "$?" "REQ-002 AC-3: a name with .. exits 2"
run_helper "$SCRATCH/repo-d" "/abs.txt"
assert_equals "2" "$?" "REQ-002 AC-3: an absolute name exits 2"
run_helper "$SCRATCH/repo-e" "-f"
assert_equals "2" "$?" "REQ-002 AC-3: a name that starts with - exits 2"
assert_equals "none" "$(ls -d "$SCRATCH"/repo-c "$SCRATCH"/repo-d "$SCRATCH"/repo-e 2>/dev/null | head -1 | grep . || echo none)" \
  "REQ-002 AC-3: no repo is left behind"

echo ""
echo "=== REQ-002: the helper source passes no force flag ==="
assert_not_contains "--force" "$(cat "$HELPER")" "REQ-002: no --force in the helper"
assert_equals "0" "$(grep -cE 'add (-[A-Za-z]*f|--f)' "$HELPER")" "REQ-002: no forced add in the helper"

print_summary
