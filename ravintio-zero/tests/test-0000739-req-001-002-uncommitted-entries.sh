#!/usr/bin/env bash
# 0000739 req-001: initiative-status.mjs warns about uncommitted backlog entries.
#
# Every fixture is a real git repo in a temporary folder. The work tree sits on feat/demo,
# where .next-id is 0000060. The initiative branch holds .next-id 0000100 and the folder
# 0000090-merged-entry. A script that reads the work tree for the counter fails here.
# No fixture has a remote, so no case uses the network.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/git-isolation.sh"

STATUS="$ZERO_DIR/scripts/initiative-status.mjs"
WORK="$(mktemp -d -t ravintio_0000739_XXXXXX)"
require_workspace "$WORK"
isolate_git_env
exit_on_signal
trap 'rm -rf "$WORK"; remove_git_isolation' EXIT
# A personal ignore file would change which folders git lists.
export XDG_CONFIG_HOME="$WORK/xdg"

BRANCH="initiative/0000001-demo"
WARN="I-C Run: status: warning:"
PLAIN="$WARN uncommitted backlog entry plan/backlog"
NO_LIST="$WARN could not list uncommitted backlog entries"

# gitc <repo> <args...>: git with an explicit identity and no hooks.
gitc() {
  local d="$1"; shift
  git -C "$d" -c user.email=t@example.com -c user.name=Tester -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"
}

# chart <root> <branch field>: an active chart with two steps.
chart() {
  mkdir -p "$1/plan/current-initiative"
  {
    printf -- '---\nstatus: active\nposition: 2\n---\n# Initiative\n\n**Branch:** %s\n\n## Steps\n\n' "$2"
    printf '| Step | Feature id | Title | Bump | Version | Status |\n|---|---|---|---|---|---|\n'
    printf '| 1 | 0000002-feat-1 | Title 1 | minor | 1.1.0 | merged |\n'
    printf '| 2 | 0000003-feat-2 | Title 2 | minor | 1.2.0 | pending |\n'
  } > "$1/plan/current-initiative/initiative.md"
}

# entry <root> <folder name>: a backlog folder that holds one file.
entry() {
  mkdir -p "$1/plan/backlog/$2"
  printf 'SECRET-ENTRY-TEXT\n' > "$1/plan/backlog/$2/entry.md"
}

counter() { mkdir -p "$1/plan/backlog"; printf '%s\n' "$2" > "$1/plan/backlog/.next-id"; }

commit_all() { gitc "$1" add -A && gitc "$1" commit -q --allow-empty -m "$2"; }

# make_repo <name>: prints the repo path.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d"
  git init -q "$d"
  gitc "$d" symbolic-ref HEAD refs/heads/feat/demo
  chart "$d" "$BRANCH"
  counter "$d" 0000060
  entry "$d" 0000050-tracked
  printf '# Backlog\n' > "$d/plan/backlog/index.md"
  printf 'plan/backlog/0000210-ignored/\n' > "$d/.gitignore"
  commit_all "$d" "base"
  gitc "$d" switch -q -c "$BRANCH"
  counter "$d" 0000100
  entry "$d" 0000090-merged-entry
  commit_all "$d" "merged entry"
  gitc "$d" switch -q feat/demo
  echo "$d"
}

# set_origin_ref <repo> <counter> [folder]: points refs/remotes/origin/<branch> at a commit
# that sits on top of the local branch. Call it before the case adds untracked folders.
set_origin_ref() {
  gitc "$1" switch -q -c sibling "$BRANCH"
  counter "$1" "$2"
  [ -z "${3:-}" ] || entry "$1" "$3"
  commit_all "$1" "sibling"
  gitc "$1" update-ref "refs/remotes/origin/$BRANCH" HEAD
  gitc "$1" switch -q feat/demo
  gitc "$1" branch -q -D sibling
}

# run <root>: sets OUT, CODE, and WARNINGS (the warning lines, sorted).
run() {
  OUT="$(node "$STATUS" --root "$1" 2>&1)"
  CODE=$?
  WARNINGS="$(printf '%s\n' "$OUT" | LC_ALL=C grep "^$WARN" | LC_ALL=C sort)"
}

# view <label>: the rest of the status view printed and the script exited 0.
view() {
  assert_exit_zero "$CODE" "$1: exits 0"
  assert_contains "I-C Run: status: driver stopped" "$OUT" "$1: driver line"
  assert_contains "I-C Run: status: merged 1, ready 0, running 0, pending 1 of 2" "$OUT" "$1: counts line"
  assert_contains "I-C Run: status: no live stops" "$OUT" "$1: stops line"
}

echo "=== req-001 AC-1: one untracked entry above the counter ==="
R="$(make_repo a)"
entry "$R" 0000200-new-entry
run "$R"
view "req-001 AC-1"
assert_equals "$PLAIN/0000200-new-entry" "$WARNINGS" "req-001 AC-1: one warning line names the folder"
assert_not_contains "SECRET-ENTRY-TEXT" "$OUT" "req-001 AC-1: entry content never printed"

echo "=== req-001 AC-1: one line for each untracked folder ==="
R="$(make_repo b)"
entry "$R" 0000201-first
entry "$R" 0000202-second
entry "$R" notes-without-id
run "$R"
assert_equals "$PLAIN/0000201-first
$PLAIN/0000202-second
$PLAIN/notes-without-id" "$WARNINGS" "req-001 AC-1: three folders give three lines"

echo "=== req-001 AC-1: nothing untracked gives no warning ==="
R="$(make_repo c)"
run "$R"
view "req-001 AC-1 clean"
assert_equals "" "$WARNINGS" "req-001 AC-1: a clean repo prints no warning line"
entry "$R" 0000210-ignored
mkdir -p "$R/plan/backlog/0000211-empty"
printf 'more\n' > "$R/plan/backlog/0000050-tracked/notes.md"
gitc "$R" rm -q --cached plan/backlog/index.md plan/backlog/.next-id
run "$R"
view "req-001 AC-1 quiet"
assert_equals "" "$WARNINGS" "req-001 AC-1: tracked, ignored, empty, index.md, and .next-id give no warning"

echo "=== req-001 AC-2: a used id that the branch holds ==="
R="$(make_repo d)"
entry "$R" 0000090-local-entry
run "$R"
view "req-001 AC-2"
assert_equals "$PLAIN/0000090-local-entry: id 0000090 is at or below $BRANCH .next-id 0000100; $BRANCH holds plan/backlog/0000090-merged-entry" \
  "$WARNINGS" "req-001 AC-2: the line names the counter and the folder on the branch"

echo "=== req-001 AC-2: at or below the counter, with no other folder ==="
R="$(make_repo e)"
entry "$R" 0000070-below
entry "$R" 0000100-equal
entry "$R" 0000101-above
run "$R"
assert_equals "$PLAIN/0000070-below: id 0000070 is at or below $BRANCH .next-id 0000100
$PLAIN/0000100-equal: id 0000100 is at or below $BRANCH .next-id 0000100
$PLAIN/0000101-above" "$WARNINGS" "req-001 AC-2: below and equal clash, above does not"

echo "=== req-001 AC-2: the branch holds the same folder name ==="
R="$(make_repo f)"
entry "$R" 0000090-merged-entry
run "$R"
assert_equals "$PLAIN/0000090-merged-entry: id 0000090 is at or below $BRANCH .next-id 0000100" \
  "$WARNINGS" "req-001 AC-2: the same name is not a different folder"

echo "=== req-001 AC-2: the origin ref holds the higher counter ==="
R="$(make_repo g)"
set_origin_ref "$R" 0000300 0000200-sibling
entry "$R" 0000200-local
run "$R"
assert_equals "$PLAIN/0000200-local: id 0000200 is at or below $BRANCH .next-id 0000300; $BRANCH holds plan/backlog/0000200-sibling" \
  "$WARNINGS" "req-001 AC-2: the higher origin counter wins"

echo "=== req-001 AC-2: the local ref holds the higher counter ==="
R="$(make_repo h)"
gitc "$R" update-ref "refs/remotes/origin/$BRANCH" feat/demo
entry "$R" 0000080-local
run "$R"
assert_equals "$PLAIN/0000080-local: id 0000080 is at or below $BRANCH .next-id 0000100" \
  "$WARNINGS" "req-001 AC-2: the higher local counter wins"

echo "=== req-001 AC-2: only the origin ref exists ==="
R="$(make_repo i)"
set_origin_ref "$R" 0000100
gitc "$R" branch -q -D "$BRANCH"
entry "$R" 0000090-local-entry
run "$R"
assert_equals "$PLAIN/0000090-local-entry: id 0000090 is at or below $BRANCH .next-id 0000100; $BRANCH holds plan/backlog/0000090-merged-entry" \
  "$WARNINGS" "req-001 AC-2: the origin ref alone gives the claim"

echo "=== req-001 AC-3: a root with no .git entry ==="
PARENT="$(make_repo j)"
R="$PARENT/nested"
chart "$R" "$BRANCH"
counter "$R" 0000060
entry "$R" 0000070-local
run "$R"
view "req-001 AC-3 no repo"
assert_equals "" "$WARNINGS" "req-001 AC-3: no .git entry gives no warning line"

echo "=== req-001 AC-3: git fails in a repo ==="
R="$(make_repo k)"
entry "$R" 0000070-local
rm -rf "$R/.git"
printf 'this is not a gitfile\n' > "$R/.git"
run "$R"
view "req-001 AC-3 broken repo"
assert_equals "$NO_LIST" "$WARNINGS" "req-001 AC-3: exactly one warning line"
assert_not_contains "fatal:" "$OUT" "req-001 AC-3: no raw git error"

echo "=== req-001 AC-3: the initiative branch has no ref ==="
R="$(make_repo l)"
gitc "$R" branch -q -D "$BRANCH"
entry "$R" 0000050-local
run "$R"
view "req-001 AC-3 no ref"
assert_equals "$PLAIN/0000050-local" "$WARNINGS" "req-001 AC-3: no ref claims no clash"

echo "=== req-001 AC-3: the chart holds a bad branch name ==="
# feat/demo exists and its counter is above the id, so an unchecked name would claim a clash.
R="$(make_repo m)"
chart "$R" feat/demo
entry "$R" 0000030-local
run "$R"
view "req-001 AC-3 bad branch"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: a bad branch name claims no clash"
chart "$R" '--output=pwned'
run "$R"
view "req-001 AC-3 option as branch"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: an option as branch name claims no clash"

echo "=== req-001 AC-3: the counter on the branch is not a number ==="
R="$(make_repo n)"
gitc "$R" switch -q "$BRANCH"
counter "$R" 00x0100
commit_all "$R" "bad counter"
gitc "$R" switch -q feat/demo
entry "$R" 0000030-local
run "$R"
view "req-001 AC-3 bad counter"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: a bad counter claims no clash"
assert_not_contains "00x0100" "$OUT" "req-001 AC-3: the raw counter is not printed"

echo "=== req-001: control characters in a folder name ==="
R="$(make_repo o)"
entry "$R" "$(printf '0000200-a\033b\nc\td\177e')"
run "$R"
view "req-001 control characters"
assert_equals "$PLAIN/0000200-a b c d e" "$WARNINGS" "req-001: control characters become spaces"
assert_equals "4" "$(printf '%s\n' "$OUT" | wc -l | tr -d ' ')" "req-001: a newline in a name adds no output line"

echo "=== req-001: a long folder name is cut ==="
R="$(make_repo p)"
LONG="0000200-$(printf 'x%.0s' $(seq 1 222))"
entry "$R" "$LONG"
run "$R"
assert_equals "$PLAIN/${LONG:0:200}" "$WARNINGS" "req-001: the name is cut to 200 characters"

echo "=== req-001: the status script writes nothing ==="
R="$(make_repo q)"
set_origin_ref "$R" 0000300
entry "$R" 0000090-local-entry
state() {
  gitc "$1" --no-optional-locks status --porcelain --untracked-files=all
  gitc "$1" for-each-ref
  gitc "$1" symbolic-ref HEAD
}
files() { (cd "$1" && find . -type f -exec cksum {} + | LC_ALL=C sort); }
STATE_BEFORE="$(state "$R")"
FILES_BEFORE="$(files "$R")"
run "$R"
FILES_AFTER="$(files "$R")"
assert_contains "$PLAIN/0000090-local-entry" "$WARNINGS" "req-001: the run reached the detection"
assert_equals "$FILES_BEFORE" "$FILES_AFTER" "req-001: no file changes, .git included"
assert_equals "$STATE_BEFORE" "$(state "$R")" "req-001: git status and refs stay"

echo "=== req-001: repo config and the environment don't steer git ==="
R="$(make_repo s)"
printf '#!/bin/sh\ntouch "%s"\n' "$WORK/fsmonitor-ran" > "$WORK/fsmonitor.sh"
chmod +x "$WORK/fsmonitor.sh"
entry "$R" 0000200-new-entry
gitc "$R" config core.fsmonitor "$WORK/fsmonitor.sh"
OUT="$(GIT_DIR="$WORK/none" node "$STATUS" --root "$R" 2>&1)"
assert_contains "$PLAIN/0000200-new-entry" "$OUT" "req-001: an inherited GIT_DIR hides no entry"
assert_equals "no" "$([ -e "$WORK/fsmonitor-ran" ] && echo yes || echo no)" "req-001: core.fsmonitor runs no command"

print_summary
