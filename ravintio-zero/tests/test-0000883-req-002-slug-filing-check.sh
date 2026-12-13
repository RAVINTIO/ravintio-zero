#!/usr/bin/env bash
# 0000883 req-002: backlog-slug-check.mjs names an open entry that holds the slug.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

CHECK="$ZERO_DIR/scripts/backlog-slug-check.mjs"
SKILL="$ZERO_DIR/skills/ravintio-file-backlog/SKILL.md"
TMP="$(mktemp -d -t ravintio_0000883_002_XXXXXX)"
[ -n "$TMP" ] || exit 1
trap 'rm -rf "$TMP"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

new_repo() {
  mkdir -p "$1/plan/backlog"
  git -C "$1" init -q
  git -C "$1" config user.email t@example.com
  git -C "$1" config user.name Tester
  printf '0000100\n' > "$1/plan/backlog/.next-id"
  git -C "$1" commit -q --allow-empty -m seed
}

# run <args...>: sets OUT, ERR, and RC.
run() {
  OUT="$(node "$CHECK" "$@" 2>"$TMP/err")"
  RC=$?
  ERR="$(cat "$TMP/err")"
}

echo "=== AC-1: the target holds the slug ==="
new_repo "$TMP/a"
mkdir "$TMP/a/plan/backlog/0000010-same-slug"
run --target "$TMP/a" --slug same-slug
assert_equals "1" "$RC" "AC-1: exit 1"
assert_contains "0000010-same-slug" "$OUT" "AC-1: the line names the entry"
run --target "$TMP/a" --slug other-slug
assert_equals "0" "$RC" "AC-1: a different slug exits 0"
assert_equals "backlog-slug-check: ok" "$OUT" "AC-1: prints ok"

echo "=== AC-2: a sibling worktree holds the slug ==="
new_repo "$TMP/b"
git -C "$TMP/b" worktree add -q -b feat/step "$TMP/b-step"
mkdir "$TMP/b-step/plan/backlog/0000011-step-slug" 2>/dev/null || mkdir -p "$TMP/b-step/plan/backlog/0000011-step-slug"
run --target "$TMP/b" --slug step-slug
assert_equals "1" "$RC" "AC-2: exit 1"
assert_contains "0000011-step-slug" "$OUT" "AC-2: the line names the entry"
assert_contains "b-step" "$OUT" "AC-2: the line names the worktree"

echo "=== AC-3: the initiative branch tip holds the slug ==="
new_repo "$TMP/c"
git init -q --bare "$TMP/c-origin.git"
git -C "$TMP/c" remote add origin "$TMP/c-origin.git"
BR=initiative/0000900-demo
BASE="$(git -C "$TMP/c" rev-parse HEAD)"
git -C "$TMP/c" checkout -q -b "$BR"
mkdir -p "$TMP/c/plan/backlog/0000012-branch-slug"
printf 'x\n' > "$TMP/c/plan/backlog/0000012-branch-slug/entry.md"
git -C "$TMP/c" update-index --add --cacheinfo "100644,$(git -C "$TMP/c" hash-object -w "$TMP/c/plan/backlog/0000012-branch-slug/entry.md"),plan/backlog/0000012-branch-slug/entry.md"
git -C "$TMP/c" commit -q -m entry
git -C "$TMP/c" push -q origin "$BR"
git -C "$TMP/c" checkout -q -b feat/work "$BASE"
rm -rf "$TMP/c/plan/backlog/0000012-branch-slug"
mkdir -p "$TMP/c/plan/current-initiative"
printf -- '---\nstatus: "active"\n---\n# Chart\n\n**Branch:** %s\n' "$BR" > "$TMP/c/plan/current-initiative/initiative.md"
run --target "$TMP/c" --slug branch-slug
assert_equals "1" "$RC" "AC-3: exit 1"
assert_contains "0000012-branch-slug" "$OUT" "AC-3: the line names the entry"
assert_contains "$BR" "$OUT" "AC-3: the line names the branch"

echo "=== usage ==="
run --target "$TMP/a"
assert_equals "2" "$RC" "usage: a missing slug exits 2"
run --target "$TMP/a" --slug 'Bad Slug'
assert_equals "2" "$RC" "usage: a bad slug exits 2"
run --target "$TMP/none" --slug ok-slug
assert_equals "2" "$RC" "usage: a missing target exits 2"

echo "=== skill ==="
assert_contains "backlog-slug-check.mjs" "$(cat "$SKILL")" "the skill runs the check"
