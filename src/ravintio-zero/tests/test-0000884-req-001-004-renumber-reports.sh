#!/usr/bin/env bash
# Tests for feature 0000884 REQ-001 to REQ-004: id-collisions.mjs rewrites a spaced ADR reference, warns about
# a missed id, skips a hand-renamed file, and names a collision it cannot fix.
# Each world is a repo where feat and main added an ADR and a backlog entry under one id.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPTS="$(cd "$SCRIPT_DIR/../scripts" && pwd)"
CLI="${IC_MODULE:-$SCRIPTS/id-collisions.mjs}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_world NAME: sets R with feat checked out. feat adds ADR 0301, backlog 0000010, and notes.md. main adds the same ids.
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
    printf -- '---\ntitle: "ADR 301: mine"\n---\n# ADR-0301 - mine\n' > docs/adr/0301-mine.md
    mkdir -p plan/backlog/0000010-mine
    printf -- '---\ntitle: "Backlog Entry: 0000010 - mine"\n---\n# Backlog Entry: 0000010 - mine\n' > plan/backlog/0000010-mine/entry.md
    printf 'see ADR 0301 for the rule\ncited as ADR-0301 too\nrange 0301 to 0305\n' > notes.md
    git add -A && git commit -q -m mine
    git checkout -q main
    printf -- '---\ntitle: "ADR 301: theirs"\n---\n# ADR-0301 - theirs\n' > docs/adr/0301-theirs.md
    mkdir -p plan/backlog/0000010-theirs
    printf -- '---\ntitle: "Backlog Entry: 0000010 - theirs"\n---\n# Backlog Entry: 0000010 - theirs\n' > plan/backlog/0000010-theirs/entry.md
    printf 'ADR 0301 is theirs\n' > theirs.md
    git add -A && git commit -q -m theirs
    git checkout -q feat
  )
}

run() {
  OUT="$(cd "$R" && node "$CLI" "$@" 2>&1)"
  CODE=$?
}

echo "=== REQ-001: a spaced ADR reference ==="
make_world spaced
git -C "$R" merge -q --no-edit main
run
assert_equals "0" "$CODE" "REQ-001: exits 0"
assert_contains "see ADR 0302 for the rule" "$(cat "$R/notes.md")" "REQ-001 AC-1: the spaced form holds the new number"
assert_contains "cited as ADR-0302 too" "$(cat "$R/notes.md")" "REQ-001 AC-2: the hyphen form holds the new number"
assert_contains "ADR 0301 is theirs" "$(cat "$R/theirs.md")" "REQ-001 AC-3: a base line keeps its number"

echo "=== REQ-002: a warning for a missed id ==="
assert_contains "warning: notes.md:3: still holds 0301" "$OUT" "REQ-002 AC-1: the missed range line is named"
assert_not_contains "warning: notes.md:1:" "$OUT" "REQ-002 AC-2: a rewritten line draws no warning"
assert_not_contains "warning: notes.md:2:" "$OUT" "REQ-002 AC-2: a rewritten hyphen line draws no warning"
assert_equals "0" "$CODE" "REQ-002 AC-3: a warning leaves the exit code at 0"

echo "=== REQ-003: an ADR that the agent renamed by hand ==="
make_world handadr
git -C "$R" merge -q --no-commit --no-ff main
git -C "$R" mv docs/adr/0301-mine.md docs/adr/0305-mine.md
run
assert_equals "0" "$CODE" "REQ-003 AC-1: exits 0 after a hand rename ($OUT)"
assert_contains "skipped: adr 0301" "$OUT" "REQ-003 AC-1: prints the skip"

echo "=== REQ-003: a backlog entry that the agent renamed by hand ==="
make_world handbacklog
git -C "$R" merge -q --no-commit --no-ff main
git -C "$R" mv plan/backlog/0000010-mine plan/backlog/0000020-mine
run
assert_equals "0" "$CODE" "REQ-003 AC-2: exits 0 after a hand rename ($OUT)"
assert_contains "skipped: backlog 0000010" "$OUT" "REQ-003 AC-2: prints the skip"

echo "=== REQ-003: a file that is still in the index ==="
make_world plain
git -C "$R" merge -q --no-edit main
run
assert_not_contains "skipped:" "$OUT" "REQ-003 AC-3: no skip"
assert_contains "renumbered: adr 0301 -> 0302" "$OUT" "REQ-003 AC-3: renumbers the ADR"

echo "=== REQ-004: a collision that cannot be fixed ==="
make_world blocked
git -C "$R" merge -q --no-edit main
printf 'in the way\n' > "$R/docs/adr/0302-mine.md"
run
assert_equals "1" "$CODE" "REQ-004 AC-1: exits 1"
assert_contains "unresolved: adr 0301:" "$OUT" "REQ-004 AC-1: names the collision and a reason"
assert_contains "renumbered: backlog 0000010 -> 0000011" "$OUT" "REQ-004 AC-2: the other collision still renumbers"
assert_equals "unresolved: adr 0301:" "$(printf '%s\n' "$OUT" | tail -1 | cut -c1-21)" "REQ-004 AC-2: the last line is the unresolved line"

echo "=== REQ-004: the function returns the failure ==="
make_world fn
git -C "$R" merge -q --no-edit main
printf 'in the way\n' > "$R/docs/adr/0302-mine.md"
RESULT="$(cd "$R" && node --input-type=module -e "
import { renumberCollisions } from '$CLI';
const r = renumberCollisions({ root: process.cwd() });
console.log(JSON.stringify({ n: r.length, unresolved: r.unresolved.map((u) => u.kind + ' ' + u.from) }));
" 2>&1)"
assert_equals '{"n":1,"unresolved":["adr 0301"]}' "$RESULT" "REQ-004 AC-3: the call returns and carries one unresolved item"

print_summary
