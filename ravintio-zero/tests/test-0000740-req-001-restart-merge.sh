#!/usr/bin/env bash
# Tests for feature 0000740, REQ-001 to REQ-003: a restart merges the initiative tip into a step
# worktree that holds commits of its own.
#
# Each case builds a real repo with a bare origin and a stub claude. The stub records the head of
# the worktree it starts in. A running file with no ready file makes the driver restart the step.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

yes_no() { [ -e "$1" ] && echo yes || echo no; }

# commit_in <repo> <path> <text> <message>: writes one file and commits it.
commit_in() {
  mkdir -p "$(dirname "$1/$2")"
  printf '%s\n' "$3" > "$1/$2"
  git -C "$1" add "$2"
  git -C "$1" commit -q -m "$4"
}

# restart_case <name>: builds a repo with a base counter, cuts the step 1 worktree, then marks the
# step as running. Sets R, S, and WT.
restart_case() {
  R="$(make_repo "$1" 1 '1||')"
  S="$(dirname "$R")/stub"
  commit_in "$R" plan/backlog/.next-id 0000005 "base counter"
  commit_in "$R" src.txt base "base source"
  git -C "$R" push -q origin "$BRANCH_NAME"
  WT="$R/plan/.initiative-worktrees/step-1"
  git -C "$R" worktree add -q --no-track -b feat/0000051-s1 "$WT" "$(git -C "$R" rev-parse HEAD)"
  mkdir -p "$R/plan/.initiative-control/step-1"
  printf '999999\n' > "$R/plan/.initiative-control/step-1/running"
}

# move_tip <path> <text>: commits one file on the initiative branch and pushes it. Sets NEW.
move_tip() {
  commit_in "$R" "$1" "$2" "tip change"
  git -C "$R" push -q origin "$BRANCH_NAME"
  NEW="$(git -C "$R" rev-parse HEAD)"
}

# entry_in <repo> <id> <name>: commits a valid backlog entry with the id and name.
entry_in() {
  mkdir -p "$1/plan/backlog/$2-$3"
  printf '%s\n' '---' "title: \"Backlog Entry: $2 - $3\"" 'summary: "A test entry."' 'status: "open"' \
    'priority: "low"' 'theme: "initiative"' '---' "# Backlog Entry: $2 - $3" "text $3 $2" > "$1/plan/backlog/$2-$3/entry.md"
  git -C "$1" add plan/backlog
  git -C "$1" commit -q -m "entry $3"
}

# head_file <commit> <path>: prints a file at a commit. The stub queue removes the worktree after a merge.
head_file() { git -C "$R" show "$1:$2" 2>/dev/null; }

is_ancestor() { git -C "$R" merge-base --is-ancestor "$1" "$2" && echo yes || echo no; }

echo ""
echo "=== REQ-001 AC-1: own commit and newer tip ==="
restart_case own
commit_in "$WT" own.txt "own work" "own work"
OWN="$(git -C "$WT" rev-parse HEAD)"
move_tip late-chart-edit.txt "chart edit"
run_sched "$R"
SESSION_HEAD="$(stub_env "$R" 1 head)"
assert_equals "0" "$CODE" "AC-1: driver exits 0"
assert_equals "yes" "$(is_ancestor "$NEW" "$SESSION_HEAD")" "AC-1: the tip is an ancestor of the session head"
assert_equals "yes" "$(is_ancestor "$OWN" "$SESSION_HEAD")" "AC-1: the own commit stays"
assert_contains "I-C Run: Merged: step 1 worktree merged the initiative branch" "$OUT" "AC-1: prints a Merged line"
assert_not_contains "Refreshed:" "$OUT" "AC-1: prints no Refreshed line"

echo ""
echo "=== REQ-001 AC-2: no own commit ==="
restart_case plain
move_tip late-chart-edit.txt "chart edit"
run_sched "$R"
assert_equals "$NEW" "$(stub_env "$R" 1 head)" "AC-2: the session starts on the tip"
assert_contains "I-C Run: Refreshed: step 1 worktree moved to the initiative branch" "$OUT" "AC-2: prints a Refreshed line"
assert_not_contains "Merged:" "$OUT" "AC-2: prints no Merged line"

echo ""
echo "=== REQ-001 AC-3: head already current ==="
restart_case current
commit_in "$WT" own.txt "own work" "own work"
run_sched "$R"
assert_equals "0" "$CODE" "AC-3: driver exits 0"
assert_not_contains "Refreshed:" "$OUT" "AC-3: prints no Refreshed line"
assert_not_contains "Merged:" "$OUT" "AC-3: prints no Merged line"

echo ""
echo "=== REQ-002 AC-1: a shared file conflict resolves ==="
restart_case counter
commit_in "$WT" plan/backlog/.next-id 0000007 "own counter"
move_tip plan/backlog/.next-id 0000009
run_sched "$R"
assert_equals "0" "$CODE" "AC-1: driver exits 0"
assert_equals "0000009" "$(head_file "$(stub_env "$R" 1 head)" plan/backlog/.next-id)" "AC-1: the counter holds the higher value"

echo ""
echo "=== REQ-002 AC-2: an id collision is renumbered ==="
restart_case collide
entry_in "$WT" 0000020 own
entry_in "$R" 0000020 theirs
git -C "$R" push -q origin "$BRANCH_NAME"
run_sched "$R"
SESSION_HEAD="$(stub_env "$R" 1 head)"
assert_equals "0" "$CODE" "AC-2: driver exits 0"
assert_equals "" "$(head_file "$SESSION_HEAD" plan/backlog/0000020-own/entry.md)" "AC-2: the old id is gone"
assert_contains "text own 0000021" "$(head_file "$SESSION_HEAD" plan/backlog/0000021-own/entry.md)" "AC-2: the step entry holds a new id"
assert_contains "text theirs 0000020" "$(head_file "$SESSION_HEAD" plan/backlog/0000020-theirs/entry.md)" "AC-2: the tip entry keeps its id"

echo ""
echo "=== REQ-003 AC-1 and AC-2: a conflict outside the shared files stops the step ==="
restart_case conflict
commit_in "$WT" src.txt "own text" "own source"
OWN="$(git -C "$WT" rev-parse HEAD)"
move_tip src.txt "tip text"
run_sched "$R"
assert_equals "1" "$CODE" "AC-1: driver exits 1"
assert_contains "I-C Run: Blocked: step 1 worktree could not merge the initiative branch" "$OUT" "AC-1: names the step"
assert_contains "src.txt" "$OUT" "AC-1: names the file"
assert_equals "no" "$(yes_no "$(git -C "$WT" rev-parse --absolute-git-dir)/MERGE_HEAD")" "AC-2: no merge stays in progress"
assert_equals "$OWN" "$(git -C "$WT" rev-parse HEAD)" "AC-2: the head stays on the own commit"
assert_equals "no" "$(yes_no "$S/1.started")" "AC-2: no session started"

echo ""
echo "=== REQ-003 AC-3: the merge script cannot run ==="
restart_case nobin
commit_in "$WT" own.txt "own work" "own work"
move_tip late-chart-edit.txt "chart edit"
export COORDINATOR_MERGE_BIN="$WORK/missing-merge.mjs"
run_sched "$R"
unset COORDINATOR_MERGE_BIN
assert_equals "1" "$CODE" "AC-3: driver exits 1"
assert_contains "I-C Run: Blocked: step 1 worktree could not merge the initiative branch" "$OUT" "AC-3: names the step"
assert_equals "no" "$(yes_no "$S/1.started")" "AC-3: no session started"

print_summary
