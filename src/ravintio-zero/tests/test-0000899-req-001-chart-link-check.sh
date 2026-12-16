#!/usr/bin/env bash
# Tests for feature 0000899 REQ-001: chart-link-check.mjs fails a branch that adds a link to the
# active chart under src/{component}/docs/.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

CHECK="$SCRIPT_DIR/../scripts/chart-link-check.mjs"
TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

LINK='See plan/current-initiative/initiative.md.'

new_repo() {
  local d; d="$(mktemp -d "$TMP_ROOT/r.XXXXXX")"
  git init -q -b main "$d"
  mkdir -p "$d/src/app/docs" "$d/src/app/lib"
  printf '%s\n' "$LINK" > "$d/src/app/docs/old.md"
  printf 'one\ntwo\nthree\nfour\n' > "$d/src/app/lib/note.md"
  (cd "$d" && git add -A && git commit -q -m init && git checkout -q -b feat)
  echo "$d"
}
commit() { (cd "$1" && git add -A && git commit -q -m change); }
check() { OUT="$(cd "$1" && node "$CHECK" --base "${2:-main}" 2>&1)"; CODE=$?; }

echo "=== AC-1: an added link fails ==="
d="$(new_repo)"; printf '%s\n' "$LINK" > "$d/src/app/docs/new.md"; commit "$d"; check "$d"
assert_equals "1" "$CODE" "AC-1: an added file exits 1"
assert_contains "src/app/docs/new.md" "$OUT" "AC-1: names the file"

d="$(new_repo)"; mv "$d/src/app/lib/note.md" "$d/src/app/docs/note.md"; printf '%s\n' "$LINK" >> "$d/src/app/docs/note.md"; commit "$d"; check "$d"
assert_equals "1" "$CODE" "AC-1: a renamed file with the link exits 1"

d="$(new_repo)"; printf '*.md binary\n' > "$d/.gitattributes"; printf '%s\n' "$LINK" > "$d/src/app/docs/attr.md"; commit "$d"; check "$d"
assert_equals "1" "$CODE" "AC-1: a binary attribute does not hide the link"

echo "=== AC-2: a clean branch passes ==="
d="$(new_repo)"; printf '%s\n' "$LINK" > "$d/src/app/lib/code.js"; rm "$d/src/app/docs/old.md"; commit "$d"; check "$d"
assert_equals "0" "$CODE" "AC-2: a link outside docs and a deleted doc exit 0"

d="$(new_repo)"; printf '%s\n' "$LINK" > "$d/src/app/docs/loose.md"; check "$d"
assert_equals "0" "$CODE" "AC-2: an uncommitted file exits 0"

echo "=== AC-3: a bad base exits 2 ==="
d="$(new_repo)"; check "$d" "nosuchref"
assert_equals "2" "$CODE" "AC-3: an unknown ref exits 2"
check "$d" "--output=x"
assert_equals "2" "$CODE" "AC-3: a ref that starts with a dash exits 2"

echo "=== both workflow files run the check ==="
assert_contains "scripts/chart-link-check.mjs" "$(cat "$SCRIPT_DIR/../hooks/ravintio.yml")" "the shipped workflow runs it"

print_summary
