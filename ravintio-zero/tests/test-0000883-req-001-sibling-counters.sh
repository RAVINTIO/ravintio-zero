#!/usr/bin/env bash
# 0000883 req-001: reserve-id.mjs starts a block above the counters of the other worktrees.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

RESERVE="$ZERO_DIR/scripts/reserve-id.mjs"
TMP="$(mktemp -d -t ravintio_0000883_001_XXXXXX)"
[ -n "$TMP" ] || exit 1
trap 'rm -rf "$TMP"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_world <name>: a main tree with counter 0000100 and a step worktree beside it.
make_world() {
  local w="$TMP/$1"
  mkdir -p "$w/main/plan/backlog"
  git -C "$w/main" init -q
  git -C "$w/main" config user.email t@example.com
  git -C "$w/main" config user.name Tester
  printf '0000100\n' > "$w/main/plan/backlog/.next-id"
  git -C "$w/main" add plan/backlog/.next-id
  git -C "$w/main" commit -q -m seed
  git -C "$w/main" worktree add -q -b feat/step "$w/step"
}

# run <dir> <args...>: sets OUT, ERR, and RC.
run() {
  local dir="$1"
  shift
  OUT="$(cd "$dir" && node "$RESERVE" "$@" 2>"$TMP/err")"
  RC=$?
  ERR="$(cat "$TMP/err")"
}

echo "=== AC-1: a sibling counter wins ==="
make_world a
printf '0000150\n' > "$TMP/a/step/plan/backlog/.next-id"
run "$TMP/a/main"
assert_equals "0" "$RC" "AC-1: exit 0"
assert_equals "0000150" "$OUT" "AC-1: the main tree starts at the sibling value"
run "$TMP/a/step"
assert_equals "0000151" "$OUT" "AC-1: the step worktree starts above the main tree reservation"

echo "=== AC-2: a lone worktree keeps today's output ==="
mkdir -p "$TMP/b/plan/backlog"
git -C "$TMP/b" init -q
printf '0000100\n' > "$TMP/b/plan/backlog/.next-id"
run "$TMP/b" 2
assert_equals "0000100 0000101" "$(printf '%s' "$OUT" | tr '\n' ' ' | sed 's/ $//')" "AC-2: prints the local ids"
assert_equals "" "$ERR" "AC-2: nothing on stderr"

echo "=== AC-3: the script skips an unsafe sibling counter ==="
make_world c
rm "$TMP/c/step/plan/backlog/.next-id"
printf '0000900\n' > "$TMP/c/elsewhere"
ln -s "$TMP/c/elsewhere" "$TMP/c/step/plan/backlog/.next-id"
run "$TMP/c/main"
assert_equals "0000100" "$OUT" "AC-3: a symlink counter gives the local value"
assert_contains "reserve-id: warning:" "$ERR" "AC-3: a symlink counter warns"
rm "$TMP/c/step/plan/backlog/.next-id"
printf 'not a number\n' > "$TMP/c/step/plan/backlog/.next-id"
run "$TMP/c/main"
assert_equals "0000101" "$OUT" "AC-3: a text counter gives the local value"
assert_contains "reserve-id: warning:" "$ERR" "AC-3: a text counter warns"
