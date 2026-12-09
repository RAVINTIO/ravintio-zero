#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, REQ-010: the resolver keeps both sides of a doc section.
# Each world is a fixture repo under a temp folder. The PR branch (ours) and the base (theirs) both
# change one listed file. The test merges the base, then calls resolveSharedDocs on the merge in progress.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

export SDR_MODULE="${SDR_MODULE:-$SCRIPT_DIR/../scripts/shared-doc-resolver.mjs}"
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
BASE=$'# Doc\n\n## Section\n\nline one\nline two\n\n## End\n'

# ---------------------------------------------------------------- AC-1: both sides added lines
make_world both "$DOC" "$BASE" \
  $'# Doc\n\n## Section\n\nline one\nline two\npr line\n\n## End\n' \
  $'# Doc\n\n## Section\n\nline one\nline two\nbase line\n\n## End\n'
resolve "$DOC"
assert_equals "0" "$CODE" "AC-1: the resolver succeeds when both sides add lines ($OUT)"
assert_equals "" "$(unmerged)" "AC-1: the file is staged as resolved"
TEXT="$(cat "$R/$DOC")"
assert_contains "pr line" "$TEXT" "AC-1: the result holds the PR side line"
assert_contains "base line" "$TEXT" "AC-1: the result holds the base side line"
assert_not_contains "<<<<<<<" "$TEXT" "AC-1: no marker stays in the result"
assert_equals "line two:pr line:base line" "$(grep -A2 '^line two$' "$R/$DOC" | paste -sd: -)" "AC-1: the order is base lines, PR additions, base side additions"

# ---------------------------------------------------------------- AC-2: a same-line edit stops
make_world same "$DOC" "$BASE" \
  $'# Doc\n\n## Section\n\nline one\nline two pr\n\n## End\n' \
  $'# Doc\n\n## Section\n\nline one\nline two base\n\n## End\n'
BEFORE="$(cat "$R/$DOC")"
resolve "$DOC"
assert_equals "1" "$CODE" "AC-2: a same-line edit makes the resolver throw"
assert_contains "$DOC" "$OUT" "AC-2: the error names the file"
assert_contains "$DOC:" "$OUT" "AC-2: the error names a line"
assert_equals "$DOC " "$(unmerged)" "AC-2: the merge stays unresolved"
assert_equals "$BEFORE" "$(cat "$R/$DOC")" "AC-2: the file does not change"

# ---------------------------------------------------------------- AC-3: a removed line stops
make_world removed "$DOC" "$BASE" \
  $'# Doc\n\n## Section\n\nline one\n\n## End\n' \
  $'# Doc\n\n## Section\n\nline one\nline two\nbase line\n\n## End\n'
BEFORE="$(cat "$R/$DOC")"
resolve "$DOC"
assert_equals "1" "$CODE" "AC-3: a removed base line makes the resolver throw"
assert_contains "$DOC" "$OUT" "AC-3: the error names the file"
assert_equals "$DOC " "$(unmerged)" "AC-3: nothing is staged"
assert_equals "$BEFORE" "$(cat "$R/$DOC")" "AC-3: the file does not change"

print_summary
