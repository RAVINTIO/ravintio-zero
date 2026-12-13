#!/usr/bin/env bash
# 0000883 req-006: id-collisions.mjs rewrites Markdown files only, stages literal paths,
# and refuses an --ours ref that is not HEAD or an ancestor of HEAD.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

CLI="$ZERO_DIR/scripts/id-collisions.mjs"
WORK="$(mktemp -d -t ravintio_0000883_006_XXXXXX)"
[ -n "$WORK" ] || exit 1
trap 'rm -rf "$WORK"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_world <name>: feat and main each add the backlog entry 0000010. feat also adds docs/[ab].md,
# which holds the old id, and src/app.js. The base holds docs/a.md. The test merges main into feat.
make_world() {
  R="$WORK/$1"
  mkdir -p "$R/docs" "$R/plan/backlog" "$R/src"
  git init -q -b main "$R"
  (
    cd "$R" || exit 1
    echo 0000010 > plan/backlog/.next-id
    printf 'Base note.\n' > docs/a.md
    git add -A && git commit -q -m base
    git checkout -q -b feat
    mkdir plan/backlog/0000010-mine
    printf -- '---\ntitle: mine\n---\nid 0000010\n' > plan/backlog/0000010-mine/entry.md
    printf 'See 0000010.\n' > 'docs/[ab].md'
    printf '// 0000010\n' > src/app.js
    git add -A && git commit -q -m mine
    git checkout -q main
    mkdir plan/backlog/0000010-theirs
    printf -- '---\ntitle: theirs\n---\nid 0000010\n' > plan/backlog/0000010-theirs/entry.md
    git add -A && git commit -q -m theirs
    git checkout -q feat
    git merge -q --no-edit main
  )
}

staged() { git -C "$R" diff --cached --name-only --no-renames; }

echo "=== AC-1: a source file stays ==="
make_world a
OUT="$(cd "$R" && node "$CLI" 2>&1)"
assert_contains "renumbered: backlog 0000010 -> 0000011" "$OUT" "AC-1: the entry is renumbered"
assert_equals "// 0000010" "$(cat "$R/src/app.js")" "AC-1: the source file keeps the old id"
assert_equals "See 0000011." "$(cat "$R/docs/[ab].md")" "AC-1: the Markdown file holds the new id"

echo "=== AC-2: a glob path stays literal ==="
make_world b
printf 'Edited after the merge.\n' >> "$R/docs/a.md"
(cd "$R" && node "$CLI" > /dev/null 2>&1)
assert_contains "docs/[ab].md" "$(staged)" "AC-2: the literal path is staged"
assert_not_contains "docs/a.md" "$(staged)" "AC-2: the file that the glob would match is not staged"

echo "=== AC-3: a bad ours ref stops ==="
make_world c
git -C "$R" checkout -q -b other main
printf 'x\n' > "$R/other.txt"
git -C "$R" add other.txt
git -C "$R" commit -q -m other
git -C "$R" checkout -q feat
OUT="$(cd "$R" && node "$CLI" --ours other --theirs main 2>&1)"
CODE=$?
assert_equals "2" "$CODE" "AC-3: exits 2"
assert_contains "id-collisions: the --ours ref" "$OUT" "AC-3: one clear line"
assert_equals "1" "$(printf '%s\n' "$OUT" | grep -c .)" "AC-3: no further text"
assert_not_contains "    at " "$OUT" "AC-3: no stack text"
