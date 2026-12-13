#!/usr/bin/env bash
# 0000883 req-008: initiative-queue.mjs check refuses a --base value that starts with a dash.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

HELPER="$ZERO_DIR/scripts/initiative-queue.mjs"
WORK="$(mktemp -d -t ravintio_0000883_008_XXXXXX)"
[ -n "$WORK" ] || exit 1
trap 'rm -rf "$WORK"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_repo: a repo whose branch feat adds plan/a.md on top of main. One queue item names that file for step 5.
R="$WORK/r"
mkdir -p "$R/plan/.initiative-queue/item-a"
git init -q -b main "$R"
printf '**Step:** 5\n**Destination:** plan/a.md\n\nContent: x\n' > "$R/plan/.initiative-queue/item-a/item.md"
git -C "$R" -c core.hooksPath=/dev/null commit -q --allow-empty -m base
git -C "$R" checkout -q -b feat
printf 'a\n' > "$R/plan/a.md"
git -C "$R" add plan/a.md
git -C "$R" -c core.hooksPath=/dev/null commit -q -m add

echo "=== AC-1: a flag value fails ==="
OUT="$(cd "$R" && env -u RAVINTIO_INITIATIVE_ROOT node "$HELPER" check --step 5 --base --output=x --root "$R" 2>&1)"
CODE=$?
assert_equals "1" "$CODE" "AC-1: exits 1"
assert_contains "--output=x" "$OUT" "AC-1: the line names the base value"
assert_equals "no" "$([ -e "$R/x" ] && echo yes || echo no)" "AC-1: writes no file x"

echo "=== AC-2: a normal base still works ==="
OUT="$(cd "$R" && env -u RAVINTIO_INITIATIVE_ROOT node "$HELPER" check --step 5 --base main --root "$R" 2>&1)"
CODE=$?
assert_equals "0" "$CODE" "AC-2: exits 0"
