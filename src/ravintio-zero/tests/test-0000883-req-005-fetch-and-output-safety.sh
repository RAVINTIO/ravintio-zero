#!/usr/bin/env bash
# 0000883 req-005: reserve-id.mjs and backlog-uncommitted.mjs read origin only through a set URL,
# ignore a hostile upload-pack setting, and print no Unicode format character from a folder name.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/git-isolation.sh"

RESERVE="$ZERO_DIR/scripts/reserve-id.mjs"
HELPER="$ZERO_DIR/scripts/backlog-uncommitted.mjs"
WORK="$(mktemp -d -t ravintio_0000883_005_XXXXXX)"
require_workspace "$WORK"
isolate_git_env
exit_on_signal
trap 'rm -rf "$WORK"; remove_git_isolation' EXIT
export XDG_CONFIG_HOME="$WORK/xdg"

BRANCH="initiative/0000001-demo"
SAYS="backlog-uncommitted:"

gitc() {
  local d="$1"; shift
  git -C "$d" -c user.email=t@example.com -c user.name=Tester -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"
}

# make_repo <name>: a work tree on feat/demo with .next-id 0000060, an active chart, and a
# bare repo at <name>-remote.git whose initiative branch holds .next-id 0000900.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d/plan/current-initiative" "$d/plan/backlog"
  git init -q "$d"
  gitc "$d" symbolic-ref HEAD refs/heads/feat/demo
  printf -- '---\nstatus: active\nposition: 1\n---\n# Initiative\n\n**Branch:** %s\n' "$BRANCH" > "$d/plan/current-initiative/initiative.md"
  printf '0000060\n' > "$d/plan/backlog/.next-id"
  gitc "$d" add -A
  gitc "$d" commit -q -m base
  gitc "$d" switch -q -c "$BRANCH"
  printf '0000900\n' > "$d/plan/backlog/.next-id"
  gitc "$d" add -A
  gitc "$d" commit -q -m counter
  git init -q --bare "$WORK/$1-remote.git"
  gitc "$d" push -q "$WORK/$1-remote.git" "$BRANCH"
  gitc "$d" switch -q feat/demo
  echo "$d"
}

echo "=== AC-1: no origin URL means no read ==="
R="$(make_repo a)"
cp -R "$WORK/a-remote.git" "$R/origin"
OUT="$(cd "$R" && node "$RESERVE" 2>&1)"
assert_contains "0000060" "$OUT" "AC-1: reserve-id uses the local counter"
assert_not_contains "0000900" "$OUT" "AC-1: reserve-id ignores the folder named origin"
assert_contains "reserve-id: warning:" "$OUT" "AC-1: reserve-id warns"
printf 'entry\n' > "$R/plan/backlog/note.txt"
mkdir -p "$R/plan/backlog/0000050-clash"
printf 'x\n' > "$R/plan/backlog/0000050-clash/entry.md"
OUT="$(node "$HELPER" --root "$R" --apply 2>&1)"
assert_contains "could not fetch" "$OUT" "AC-1: backlog-uncommitted warns"
assert_equals "" "$(gitc "$R" for-each-ref refs/remotes)" "AC-1: backlog-uncommitted fetches nothing from the folder"

echo "=== AC-2: a hostile upload-pack setting runs nothing ==="
R="$(make_repo b)"
MARK="$WORK/marker-reserve"
gitc "$R" config remote.origin.url "$WORK/b-remote.git"
gitc "$R" config remote.origin.uploadpack "touch $MARK; git-upload-pack"
OUT="$(cd "$R" && node "$RESERVE" 2>&1)"
assert_contains "0000900" "$OUT" "AC-2: reserve-id still reads origin"
assert_equals "no" "$([ -e "$MARK" ] && echo yes || echo no)" "AC-2: reserve-id runs no upload-pack command"
MARK="$WORK/marker-helper"
gitc "$R" config remote.origin.uploadpack "touch $MARK; git-upload-pack"
mkdir -p "$R/plan/backlog/0000050-clash"
printf 'x\n' > "$R/plan/backlog/0000050-clash/entry.md"
node "$HELPER" --root "$R" --apply > /dev/null 2>&1
assert_equals "no" "$([ -e "$MARK" ] && echo yes || echo no)" "AC-2: backlog-uncommitted runs no upload-pack command"

echo "=== AC-3: format characters become spaces ==="
R="$(make_repo c)"
NAME="0000090-a$(printf '\xe2\x80\xae')b$(printf '\xe2\x80\xa8')c"
mkdir -p "$R/plan/backlog/$NAME"
printf 'x\n' > "$R/plan/backlog/$NAME/entry.md"
OUT="$(node "$HELPER" --root "$R" 2>&1)"
assert_contains "0000090-a b c" "$OUT" "AC-3: the name prints with spaces"
assert_equals "0" "$(printf '%s' "$OUT" | grep -c "$(printf '\xe2\x80\xae')\|$(printf '\xe2\x80\xa8')")" "AC-3: the output holds neither character"
