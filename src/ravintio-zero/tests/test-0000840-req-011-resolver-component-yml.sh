#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, REQ-011: the resolver handles only the
# version field and block list fields of a component.yml.
# Each world is a fixture repo under a temp folder with a merge in progress.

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

YML="src/ravintio-zero/component.yml"

# ---------------------------------------------------------------- AC-1: versions take the higher
BASE=$'id: ravintio-zero\nversion: 0.209.0\nname: Zero\n'
make_world version "$YML" "$BASE" \
  $'id: ravintio-zero\nversion: 0.209.1\nname: Zero\n' \
  $'id: ravintio-zero\nversion: 0.210.0\nname: Zero\n'
resolve "$YML"
assert_equals "0" "$CODE" "AC-1: the resolver succeeds on two version bumps ($OUT)"
assert_equals "version: 0.210.0" "$(grep '^version:' "$R/$YML")" "AC-1: the file holds the higher version"
assert_equals "" "$(unmerged)" "AC-1: the file is staged as resolved"

# The PR side holds the higher version.
make_world version-pr "$YML" "$BASE" \
  $'id: ravintio-zero\nversion: 0.211.0\nname: Zero\n' \
  $'id: ravintio-zero\nversion: 0.210.9\nname: Zero\n'
resolve "$YML"
assert_equals "version: 0.211.0" "$(grep '^version:' "$R/$YML")" "AC-1: the PR side wins when its version is higher"

# ---------------------------------------------------------------- AC-2: list items join
LBASE=$'id: ravintio-zero\nversion: 0.209.0\ndepends_on:\n  - alpha\nname: Zero\n'
make_world list "$YML" "$LBASE" \
  $'id: ravintio-zero\nversion: 0.209.0\ndepends_on:\n  - alpha\n  - pr-item\nname: Zero\n' \
  $'id: ravintio-zero\nversion: 0.209.0\ndepends_on:\n  - alpha\n  - base-item\nname: Zero\n'
resolve "$YML"
assert_equals "0" "$CODE" "AC-2: the resolver succeeds on two list additions ($OUT)"
TEXT="$(cat "$R/$YML")"
assert_contains "- pr-item" "$TEXT" "AC-2: the list holds the PR item"
assert_contains "- base-item" "$TEXT" "AC-2: the list holds the base item"
assert_equals "1" "$(grep -c -- '- alpha' "$R/$YML")" "AC-2: the base item stays once"
assert_not_contains "<<<<<<<" "$TEXT" "AC-2: no marker stays in the file"

# Both sides add the same item: it appears once.
make_world list-same "$YML" "$LBASE" \
  $'id: ravintio-zero\nversion: 0.209.0\ndepends_on:\n  - alpha\n  - same-item\nname: Zero\n' \
  $'id: ravintio-zero\nversion: 0.209.0\ndepends_on:\n  - alpha\n  - same-item\n  - extra\nname: Zero\n'
resolve "$YML"
assert_equals "0" "$CODE" "AC-2: the resolver succeeds when both sides add one item ($OUT)"
assert_equals "1" "$(grep -c -- '- same-item' "$R/$YML")" "AC-2: a shared new item appears once"

# ---------------------------------------------------------------- AC-3: another field stops
SBASE=$'id: ravintio-zero\nversion: 0.209.0\npurpose:\n  summary: base text\nname: Zero\n'
make_world field "$YML" "$SBASE" \
  $'id: ravintio-zero\nversion: 0.209.0\npurpose:\n  summary: pr text\nname: Zero\n' \
  $'id: ravintio-zero\nversion: 0.209.0\npurpose:\n  summary: base side text\nname: Zero\n'
BEFORE="$(cat "$R/$YML")"
resolve "$YML"
assert_equals "1" "$CODE" "AC-3: a change in another field makes the resolver throw"
assert_contains "purpose.summary" "$OUT" "AC-3: the error names the field"
assert_contains "$YML" "$OUT" "AC-3: the error names the file"
assert_equals "$BEFORE" "$(cat "$R/$YML")" "AC-3: the file does not change"
assert_equals "$YML " "$(unmerged)" "AC-3: nothing is staged"

print_summary
