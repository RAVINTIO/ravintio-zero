#!/usr/bin/env bash
# Tests for feature 0000881, REQ-004: a restart commits uncommitted tracked changes before it merges
# the initiative tip into a step worktree.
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
echo "=== REQ-004 AC-1: an uncommitted tracked edit is committed before the merge ==="
restart_case dirty
commit_in "$WT" own.txt "own work" "own work"
printf '%s\n' "edited after the commit" > "$WT/own.txt"
move_tip late-chart-edit.txt "chart edit"
run_sched "$R"
SESSION_HEAD="$(stub_env "$R" 1 head)"
assert_equals "0" "$CODE" "AC-1: driver exits 0 ($OUT)"
assert_equals "yes" "$(is_ancestor "$NEW" "$SESSION_HEAD")" "AC-1: the tip is an ancestor of the session head"
assert_equals "edited after the commit" "$(head_file "$SESSION_HEAD" own.txt)" "AC-1: the edit sits in the session head"
assert_contains "I-C Run: Saved: step 1 committed uncommitted tracked changes before the merge" "$OUT" "AC-1: prints a Saved line"
assert_contains "I-C Run: Merged: step 1 worktree merged the initiative branch" "$OUT" "AC-1: prints a Merged line"

echo ""
echo "=== REQ-004 AC-2: a clean worktree gets no extra commit ==="
restart_case cleanwt
commit_in "$WT" own.txt "own work" "own work"
OWN="$(git -C "$WT" rev-parse HEAD)"
move_tip late-chart-edit.txt "chart edit"
run_sched "$R"
SESSION_HEAD="$(stub_env "$R" 1 head)"
assert_equals "0" "$CODE" "AC-2: driver exits 0"
assert_not_contains "Saved:" "$OUT" "AC-2: prints no Saved line"
assert_equals "0" "$(git -C "$R" log --format=%s "$SESSION_HEAD" | grep -c 'Save step changes' || true)" "AC-2: no save commit exists"

echo ""
echo "=== REQ-004 AC-3: a failed save stops the step ==="
restart_case failsave
commit_in "$WT" own.txt "own work" "own work"
printf '%s\n' "edited after the commit" > "$WT/own.txt"
move_tip late-chart-edit.txt "chart edit"
mkdir -p "$WORK/failhooks"
printf '#!/bin/sh\nexit 1\n' > "$WORK/failhooks/pre-commit"
chmod +x "$WORK/failhooks/pre-commit"
git -C "$R" config core.hooksPath "$WORK/failhooks"
run_sched "$R"
assert_equals "1" "$CODE" "AC-3: driver exits 1"
assert_contains "I-C Run: Blocked: step 1 worktree could not merge the initiative branch" "$OUT" "AC-3: names the step"
assert_equals "edited after the commit" "$(cat "$WT/own.txt")" "AC-3: the edit stays in the worktree"

print_summary
