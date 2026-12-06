#!/usr/bin/env bash
# Tests for feature 0000748 REQ-006 and REQ-007: initiative-queue.mjs check compares a renamed step title.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPT="${INITIATIVE_QUEUE_SCRIPT:-$SCRIPT_DIR/../scripts/initiative-queue.mjs}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset RAVINTIO_INITIATIVE_ROOT

BLOCKED="I-D Advance: Blocked: queue item rename renames step 3, and the chart row holds another title."

# make_world NAME [CHART_TITLE]: sets R. The base ref holds the chart. HEAD commits notes.md.
make_world() {
  R="$WORK/$1"
  mkdir -p "$R/plan/current-initiative"
  git init -q -b main "$R"
  cat > "$R/plan/current-initiative/initiative.md" <<EOT
# Initiative

## Lanes

| Step | Title |
|------|-------|
| 3 | A decoy title |

## Steps

| Step | Feature id | Title | Status |
|------|------------|-------|--------|
| 2 | 0000002-two | Other step | merged |
| 3 | 0000003-three | ${2:-New secret title} | pending |
EOT
  git -C "$R" add -A
  git -C "$R" commit -q -m chart
  git -C "$R" branch base
  echo n > "$R/notes.md"
  git -C "$R" add notes.md
  git -C "$R" commit -q -m notes
}

# item LINE...: writes the queue item "rename" for step 3 with the destination notes.md.
item() {
  mkdir -p "$R/plan/.initiative-queue/rename"
  { printf '**Step:** 3\n**Destination:** notes.md\n'; printf '%s\n' "$@"; } > "$R/plan/.initiative-queue/rename/item.md"
}

check() {
  OUT="$(node "$SCRIPT" check --step 3 --base "${1:-base}" --root "$R" 2>&1)"
  CODE=$?
}

echo "=== REQ-006 AC-1: a stale chart title ==="
make_world stale "Old title"
item '**Chart title:** New secret title'
check
assert_equals "1" "$CODE" "REQ-006 AC-1: exits 1"
assert_contains "$BLOCKED" "$OUT" "REQ-006 AC-1: prints the Blocked line"
assert_equals "no" "$(grep -q 'secret' <<< "$OUT" && echo yes || echo no)" "REQ-006 AC-1: never prints a title"

echo "=== REQ-006 AC-1: the base ref decides, not the working tree ==="
sed 's/Old title/New secret title/' "$R/plan/current-initiative/initiative.md" > "$R/chart.tmp"
mv "$R/chart.tmp" "$R/plan/current-initiative/initiative.md"
check
assert_equals "1" "$CODE" "REQ-006 AC-1: a working tree edit does not pass"

echo "=== REQ-006 AC-2: a matching title and no title line ==="
make_world match
item '**Chart title:** New secret title  '
check
assert_equals "0" "$CODE" "REQ-006 AC-2: a matching title passes"
assert_equals "" "$OUT" "REQ-006 AC-2: prints nothing"
item 'Some text.'
check
assert_equals "0" "$CODE" "REQ-006 AC-2: no title line passes"
item '**Chart title:** New secret title'
printf '**Step:** 3\n**Destination:** absent.md\n**Chart title:** New secret title\n' > "$R/plan/.initiative-queue/rename/item.md"
check
assert_equals "1" "$CODE" "REQ-006 AC-2: the destination check still decides"
assert_contains "missing: rename" "$OUT" "REQ-006 AC-2: names the missing destination"

echo "=== REQ-007 AC-1: an empty or repeated line ==="
make_world bad
item '**Chart title:**'
check
assert_equals "1" "$CODE" "REQ-007 AC-1: an empty line exits 1"
assert_contains "$BLOCKED" "$OUT" "REQ-007 AC-1: an empty line blocks"
item '**Chart title:** New secret title' '**Chart title:** New secret title'
check
assert_equals "1" "$CODE" "REQ-007 AC-1: two lines exit 1"
assert_contains "$BLOCKED" "$OUT" "REQ-007 AC-1: two lines block"

echo "=== REQ-007 AC-2: a list marker ==="
make_world list "Old title"
item '- **Chart title:** New secret title'
check
assert_equals "1" "$CODE" "REQ-007 AC-2: a list item is compared"
item '  * **Chart title:** Old title'
check
assert_equals "0" "$CODE" "REQ-007 AC-2: a matching list item passes"

echo "=== REQ-007 AC-1: a rename item with no destination ==="
make_world nodest "Old title"
mkdir -p "$R/plan/.initiative-queue/rename"
printf '**Step:** 3\n**Chart title:** New secret title\n' > "$R/plan/.initiative-queue/rename/item.md"
check
assert_equals "1" "$CODE" "REQ-007 AC-1: no destination still exits 1"
assert_contains "$BLOCKED" "$OUT" "REQ-007 AC-1: no destination still blocks"

echo "=== REQ-007 AC-3: an unreadable chart ==="
make_world unreadable
item '**Chart title:** New secret title'
check nosuchref
assert_equals "2" "$CODE" "REQ-007 AC-3: a missing base ref exits 2"
assert_contains "chart row" "$OUT" "REQ-007 AC-3: names the reason"
git -C "$R" checkout -q base
sed '/^| 3 | 0000003/d' "$R/plan/current-initiative/initiative.md" > "$R/chart.tmp"
mv "$R/chart.tmp" "$R/plan/current-initiative/initiative.md"
git -C "$R" commit -qam norow
git -C "$R" checkout -q main
check
assert_equals "2" "$CODE" "REQ-007 AC-3: a chart with no step row exits 2"

print_summary
