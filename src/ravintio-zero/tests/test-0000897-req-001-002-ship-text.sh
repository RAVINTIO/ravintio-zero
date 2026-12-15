#!/usr/bin/env bash
# Tests for feature 0000897, req-001 and req-002: an initiative step commits the CI duration
# marker before the archive, and ship Step 4 commits plan/current changes before the removal.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ship-text-XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo ""
echo "=== req-001 AC-1: the CI marker order in an initiative step ==="
assert_rule shp-ci-duration-marker "initiative step" 'plan/current/build-log.md' "commit it before Step 4"

echo ""
echo "=== req-002 AC-1: Step 4 commits plan/current first ==="
assert_rule shp-archive-commit-first 'commit every change under `plan/current/`' "Before the copy"

echo ""
echo "=== req-002 AC-2: the documented order archives a staged change ==="
REPO="$TMP/repo"
mkdir -p "$REPO/plan/current"
git init -q "$REPO"
g() { git -C "$REPO" -c user.name=fixture -c user.email=fixture@example.com -c commit.gpgsign=false "$@"; }
printf 'log\n' > "$REPO/plan/current/build-log.md"
g add plan/current/build-log.md
g commit -q -m "chore(fixture): seed"
printf 'CI duration\n' >> "$REPO/plan/current/build-log.md"
g add plan/current/build-log.md

g commit -q -m "chore(fixture): record the run"
assert_exit_zero $? "the plan/current change commits"
mkdir -p "$REPO/plan/_archive/x"
cp -R "$REPO/plan/current/." "$REPO/plan/_archive/x/"
g add plan/_archive/x
assert_exit_zero $? "the archive stages"
g rm -r -q plan/current
assert_exit_zero $? "the removal exits 0"

print_summary
