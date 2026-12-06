#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, REQ-012: the resolver accepts exact paths only.
# Each world is a fixture repo under a temp folder with a merge in progress. The list holds one path.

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

BASE=$'# Doc\n\nline one\n'
OURS=$'# Doc\n\nline one\npr line\n'
THEIRS=$'# Doc\n\nline one\nbase line\n'
LISTED="docs/how-zero-works.md"

# Control: the exact path resolves.
make_world exact "$LISTED" "$BASE" "$OURS" "$THEIRS"
resolve "$LISTED"
assert_equals "0" "$CODE" "control: the exact listed path resolves ($OUT)"

# ---------------------------------------------------------------- AC-1: a suffix does not match
make_world suffix "$LISTED.bak" "$BASE" "$OURS" "$THEIRS"
BEFORE="$(cat "$R/$LISTED.bak")"
resolve "$LISTED"
assert_equals "1" "$CODE" "AC-1: a conflict in a path with a suffix makes the resolver throw"
assert_contains "$LISTED.bak" "$OUT" "AC-1: the error names the path"
assert_equals "$LISTED.bak " "$(unmerged)" "AC-1: nothing is resolved"
assert_equals "$BEFORE" "$(cat "$R/$LISTED.bak")" "AC-1: the file does not change"

# ---------------------------------------------------------------- AC-2: a dot-dot segment does not match
# A dot-dot path never reaches the index, so this test feeds the list entry and the real path in both forms.
make_world dots "$LISTED" "$BASE" "$OURS" "$THEIRS"
resolve "docs/../docs/how-zero-works.md"
assert_equals "1" "$CODE" "AC-2: a list entry with a dot-dot segment does not match the real path"
assert_equals "$LISTED " "$(unmerged)" "AC-2: nothing is resolved"
OUT="$(SDR_LIST="$LISTED" node --input-type=module -e "
import { pathToFileURL } from 'node:url';
const { isListed } = await import(pathToFileURL(process.env.SDR_MODULE).href);
console.log(isListed('docs/../docs/how-zero-works.md', process.env.SDR_LIST.split(' ')));
")"
assert_equals "false" "$OUT" "AC-2: the matcher rejects a dot-dot form of a listed path"

# ---------------------------------------------------------------- AC-3: a case variant does not match
make_world case "Docs/How-Zero-Works.md" "$BASE" "$OURS" "$THEIRS"
resolve "$LISTED"
assert_equals "1" "$CODE" "AC-3: a conflict in a case variant makes the resolver throw"
assert_contains "Docs/How-Zero-Works.md" "$OUT" "AC-3: the error names the path"
assert_equals "Docs/How-Zero-Works.md " "$(unmerged)" "AC-3: nothing is resolved"

# ---------------------------------------------------------------- A prefix and a glob do not match
make_world prefix "x/$LISTED" "$BASE" "$OURS" "$THEIRS"
resolve "$LISTED"
assert_equals "1" "$CODE" "a path with an extra prefix makes the resolver throw"
make_world glob "$LISTED" "$BASE" "$OURS" "$THEIRS"
resolve "docs/*.md"
assert_equals "1" "$CODE" "a glob entry does not match a path"

print_summary
