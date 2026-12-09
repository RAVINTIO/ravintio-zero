#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, REQ-013: the shared doc list holds only the files the human approved.
# The first world uses the shipped shared-files.mjs. The others pass a fixture list to the resolver.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

export SDR_MODULE="${SDR_MODULE:-$SCRIPT_DIR/../scripts/shared-doc-resolver.mjs}"
export SF_MODULE="${SF_MODULE:-$SCRIPT_DIR/../scripts/shared-files.mjs}"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/sdr-test-XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

# make_world NAME FILE BASE OURS THEIRS: sets R. Leaves the merge of the base into feat in progress.
make_world() {
  R="$WORK/$1"
  local file="$2"
  git init -q -b main "$R"
  (
    cd "$R" || exit 1
    mkdir -p "$(dirname "$file")"
    printf '%s' "$3" > "$file"
    git add -A && git commit -q -m base
    git checkout -q -b feat
    printf '%s' "$4" > "$file"
    git add -A && git commit -q -m ours
    git checkout -q main
    printf '%s' "$5" > "$file"
    git add -A && git commit -q -m theirs
    git checkout -q feat
    git merge -q main >/dev/null 2>&1
  )
}

# resolve LIST: LIST holds space separated paths. The module gets it as data through the environment.
resolve() {
  OUT="$(cd "$R" && SDR_LIST="$1" node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const { resolveSharedDocs } = await import(pathToFileURL(process.env.SDR_MODULE).href);
try { console.log(JSON.stringify(resolveSharedDocs({ root: process.cwd(), files: process.env.SDR_LIST.split(' ').filter(Boolean) }))); }
catch (e) { console.log('ERROR: ' + e.message); process.exit(1); }
" 2>&1)"
  CODE=$?
}

unmerged() { git -C "$R" ls-files -u | cut -f2 | sort -u | tr '\n' ' '; }

DOC="docs/how-zero-works.md"
BASE=$'# Doc\n\nline one\n'
OURS=$'# Doc\n\nline one\npr line\n'
THEIRS=$'# Doc\n\nline one\nbase line\n'

# ---------------------------------------------------------------- AC-1: the shipped list holds the approved files
OUT="$(node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const m = await import(pathToFileURL(process.env.SF_MODULE).href);
console.log(JSON.stringify(m.SHARED_DOCS));
")"
assert_equals '["docs/how-zero-works.md","src/ravintio-zero/component.yml","ravintio-zero/component.yml"]' "$OUT" "AC-1: SHARED_DOCS holds the three approved files"

make_world shipped "$DOC" "$BASE" "$OURS" "$THEIRS"
OUT="$(cd "$R" && node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const m = await import(pathToFileURL(process.env.SF_MODULE).href);
try { console.log(JSON.stringify(m.resolveSharedConflicts({ root: process.cwd() }))); }
catch (e) { console.log('ERROR: ' + e.message); process.exit(1); }
" 2>&1)"
assert_equals "0" "$?" "AC-1: a both-side conflict in $DOC now resolves"
assert_contains "$DOC" "$OUT" "AC-1: the result names the file"
assert_equals "" "$(unmerged)" "AC-1: the merge leaves no unmerged path"

make_world unlisted "docs/other.md" "$BASE" "$OURS" "$THEIRS"
OUT="$(cd "$R" && node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const m = await import(pathToFileURL(process.env.SF_MODULE).href);
try { console.log(JSON.stringify(m.resolveSharedConflicts({ root: process.cwd() }))); }
catch (e) { console.log('ERROR: ' + e.message); process.exit(1); }
" 2>&1)"
assert_equals "1" "$?" "AC-1: a conflict in an unlisted doc still throws"
assert_equals "docs/other.md " "$(unmerged)" "AC-1: the unlisted doc stays unresolved"

make_world default "$DOC" "$BASE" "$OURS" "$THEIRS"
OUT="$(cd "$R" && node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const m = await import(pathToFileURL(process.env.SDR_MODULE).href);
try { console.log(JSON.stringify(m.resolveSharedDocs({ root: process.cwd() }))); }
catch (e) { console.log('ERROR: ' + e.message); process.exit(1); }
" 2>&1)"
assert_equals "0" "$?" "AC-1: the resolver with the default list resolves a listed doc"

# ---------------------------------------------------------------- AC-2: a symlink stops
R="$WORK/symlink"
git init -q -b main "$R"
(
  cd "$R" || exit 1
  mkdir -p docs
  printf '%s' "$BASE" > target.md
  ln -s target.md "$DOC"
  git add -A && git commit -q -m base
  git checkout -q -b feat
  rm "$DOC"; ln -s ours.md "$DOC"
  git add -A && git commit -q -m ours
  git checkout -q main
  rm "$DOC"; ln -s theirs.md "$DOC"
  git add -A && git commit -q -m theirs
  git checkout -q feat
  git merge -q main >/dev/null 2>&1
)
resolve "$DOC"
assert_equals "1" "$CODE" "AC-2: a symlink at a listed path makes the resolver throw"
assert_contains "symlink" "$OUT" "AC-2: the error says symlink"
assert_equals "$DOC " "$(unmerged)" "AC-2: nothing is staged"
assert_equals "1" "$([ -L "$R/$DOC" ] && echo 1 || echo 0)" "AC-2: the symlink stays a symlink"

# ---------------------------------------------------------------- AC-3: a marker line stops
make_world marker "$DOC" "$BASE" \
  $'# Doc\n\nline one\n<<<<<<< x\npr line\n' \
  "$THEIRS"
BEFORE="$(cat "$R/$DOC")"
resolve "$DOC"
assert_equals "1" "$CODE" "AC-3: a content line that is a marker makes the resolver throw"
assert_contains "conflict marker" "$OUT" "AC-3: the error says conflict marker"
assert_equals "$DOC " "$(unmerged)" "AC-3: nothing is staged"
assert_equals "$BEFORE" "$(cat "$R/$DOC")" "AC-3: the file does not change"

print_summary
