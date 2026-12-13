#!/usr/bin/env bash
# 0000883 req-003: reserve-id.mjs and backlog-uncommitted.mjs share one initiative branch module.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

MODULE="$ZERO_DIR/scripts/initiative-branch.mjs"
RESERVE="$ZERO_DIR/scripts/reserve-id.mjs"
UNCOMMITTED="$ZERO_DIR/scripts/backlog-uncommitted.mjs"

echo "=== AC-1: both scripts import the module and define none of its values ==="
for script in "$RESERVE" "$UNCOMMITTED"; do
  name="$(basename "$script")"
  assert_contains "initiative-branch.mjs" "$(cat "$script")" "AC-1: $name imports the module"
  for const in INITIATIVE_BRANCH COUNTER_VALUE GIT_GUARDS GIT_REPO_VARS; do
    defined="$(grep -cE "^(const|let) $const =" "$script")"
    assert_equals "0" "$defined" "AC-1: $name does not define $const"
  done
done

echo "=== AC-2: importing the module runs nothing ==="
OUT="$(node --input-type=module -e "import '$MODULE'" 2>&1)"
RC=$?
assert_equals "0" "$RC" "AC-2: the import exits 0"
assert_equals "" "$OUT" "AC-2: the import prints nothing"

echo "=== AC-3: the reader accepts one form ==="
read_branch() {
  node --input-type=module -e "
    import { chartBranch } from '$MODULE';
    const text = process.argv[1];
    console.log(String(chartBranch(text)));
  " -- "$1"
}
assert_equals "initiative/0000999-demo" "$(read_branch $'# Chart\n\n**Branch:** initiative/0000999-demo\n')" "AC-3: a valid line gives the branch"
assert_equals "null" "$(read_branch $'# Chart\n\n**Branch:** main\n')" "AC-3: a bad branch gives null"
assert_equals "null" "$(read_branch $'# Chart\n\nno line\n')" "AC-3: no line gives null"
