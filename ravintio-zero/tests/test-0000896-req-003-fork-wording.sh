#!/usr/bin/env bash
# Tests for feature 0000896, req-003: Chart words each fork in active voice under 25 words,
# names the source that settles a state fork, and the prose check still blocks a passive fork line.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
PROSE="$PACK/scripts/prose-check.mjs"
TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/fork-wording-XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo ""
echo "=== req-003 AC-1: the wording rule ==="
assert_rule rm-decisions-steps "no passive verb" "under 25 words"

echo ""
echo "=== req-003 AC-2: the state source rule ==="
assert_rule rm-decisions-steps "fork about a state" "file or command"

echo ""
echo "=== req-003 AC-3: the prose check still blocks a passive Decision applied line ==="
mkdir -p "$TMP/plan/current"
printf '# Log\n\n- Decision applied (initiative chart): freeze is not installed\n- Decision applied (initiative chart): The file is written.\n' > "$TMP/plan/current/build-log.md"
OUT="$(node "$PROSE" check --root "$TMP" --files plan/current/build-log.md 2>&1)"
assert_contains "passive" "$OUT" "a passive fork line outside a fence fails"

print_summary
