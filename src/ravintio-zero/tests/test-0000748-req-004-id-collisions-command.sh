#!/usr/bin/env bash
# Tests for feature 0000748 REQ-004: id-collisions.mjs has a command line.
# Each world is a repo where feat and main added an ADR. The test merges main into feat, then runs the command.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPTS="$(cd "$SCRIPT_DIR/../scripts" && pwd)"
CLI="${IC_MODULE:-$SCRIPTS/id-collisions.mjs}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

add_adr() {
  # add_adr NUMBER SLUG
  printf -- '---\ntitle: "ADR %s: %s"\n---\n# ADR-%s - %s\n' "${1#0}" "$2" "$1" "$2" > "docs/adr/$1-$2.md"
  git add -A
  git commit -q -m "$2"
}

# make_world NAME BASE_ADR: sets R with feat checked out. feat holds ADR 0301, main holds BASE_ADR.
make_world() {
  R="$WORK/$1"
  mkdir -p "$R/docs/adr" "$R/plan/backlog"
  git init -q -b main "$R"
  (
    cd "$R" || exit 1
    echo 0301 > docs/adr/.next-id
    echo 0000010 > plan/backlog/.next-id
    git add -A && git commit -q -m base
    git checkout -q -b feat
    add_adr 0301 mine
    git checkout -q main
    add_adr "$2" theirs
    git checkout -q feat
  )
}

# run [args...]: runs the command in R. Sets OUT and CODE.
run() {
  OUT="$(cd "$R" && node "$CLI" "$@" 2>&1)"
  CODE=$?
}

staged() { git -C "$R" diff --cached --name-only --no-renames; }
tree_state() { git -C "$R" status --porcelain; git -C "$R" rev-parse HEAD; }

echo "=== REQ-004 AC-1: a merge commit with a shared number ==="
make_world commit 0301
git -C "$R" merge -q --no-edit main
run
assert_equals "0" "$CODE" "REQ-004 AC-1: exits 0"
assert_contains "renumbered: adr 0301 -> 0302" "$OUT" "REQ-004 AC-1: prints the change"
assert_contains "docs/adr/0302-mine.md" "$(staged)" "REQ-004 AC-1: stages the rename"
assert_equals "yes" "$([ -f "$R/docs/adr/0301-theirs.md" ] && echo yes || echo no)" "REQ-004 AC-1: keeps the base file"

echo "=== REQ-004 AC-1: a merge in progress ==="
make_world progress 0301
git -C "$R" merge -q --no-commit --no-ff main
run
assert_equals "0" "$CODE" "REQ-004 AC-1: exits 0 during a merge"
assert_contains "renumbered: adr 0301 -> 0302" "$OUT" "REQ-004 AC-1: prints the change during a merge"

echo "=== REQ-004 AC-1: explicit refs, --root, and a symlinked path ==="
make_world refs 0301
git -C "$R" merge -q --no-edit main
echo later > "$R/later.txt"
git -C "$R" add later.txt
git -C "$R" commit -q -m later
ln -s "$SCRIPTS" "$WORK/link"
OUT="$(cd "$WORK" && node "$WORK/link/id-collisions.mjs" --root "$R" --ours HEAD~1^1 --theirs HEAD~1^2 2>&1)"
CODE=$?
assert_equals "0" "$CODE" "REQ-004 AC-1: exits 0 with refs through a symlink"
assert_contains "renumbered: adr 0301 -> 0302" "$OUT" "REQ-004 AC-1: the symlinked run renumbers"

echo "=== REQ-004 AC-2: no shared number ==="
make_world clean 0305
git -C "$R" merge -q --no-edit main
BEFORE="$(tree_state)"
run
assert_equals "0" "$CODE" "REQ-004 AC-2: exits 0"
assert_equals "renumbered: none" "$OUT" "REQ-004 AC-2: reports none"
assert_equals "$BEFORE" "$(tree_state)" "REQ-004 AC-2: changes nothing"

echo "=== REQ-004 AC-3: nothing to read ==="
# refused NAME EXPECTED_TEXT [args...]
refused() {
  local name="$1" want="$2"
  shift 2
  local before
  before="$(tree_state)"
  run "$@"
  assert_equals "2" "$CODE" "REQ-004 AC-3: $name exits 2"
  assert_contains "$want" "$OUT" "REQ-004 AC-3: $name names the reason"
  assert_equals "$before" "$(tree_state)" "REQ-004 AC-3: $name changes nothing"
}
make_world none 0301
refused "no merge" "not a merge commit"
refused "ours alone" "both --ours and --theirs" --ours HEAD
refused "theirs alone" "both --ours and --theirs" --theirs main
refused "a missing ref" "does not resolve" --ours HEAD --theirs nope
refused "an option as a ref" "does not resolve" --ours HEAD --theirs --all
refused "an unknown flag" "usage:" --bogus
make_world unmerged 0305
echo mine > "$R/same.txt"
git -C "$R" add same.txt
git -C "$R" commit -q -m mine-same
git -C "$R" checkout -q main
echo theirs > "$R/same.txt"
git -C "$R" add same.txt
git -C "$R" commit -q -m theirs-same
git -C "$R" checkout -q feat
git -C "$R" merge -q --no-edit main >/dev/null 2>&1
refused "unmerged files" "unmerged"

print_summary
