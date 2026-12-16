#!/usr/bin/env bash
# Tests for feature 0000748 REQ-003, REQ-005, and REQ-006: the advance, merge, and queue rule text.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
REPO_TOP="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"

ZERO_DIR="${ZERO_DIR:-$SCRIPT_DIR/..}"
STD="$ZERO_DIR/standards/roadmap-standards.md"

echo "=== REQ-003 AC-3: the text names the wait before ready ==="
assert_rule rm-advance-pipeline-wait \
  "node ravintio-zero/scripts/pipeline-wait.mjs --branch {branch}" \
  "gh run list --branch {branch}" \
  "pipeline-wait: failed"
assert_rule rm-advance-pipeline-timeout "I-D Advance: Blocked: the pipeline run for PR #{n} did not finish."
assert_rule rm-advance-ready "exits 0" "pipeline-wait.mjs"
assert_rule rm-ship-initiative-ready "only after every check" "pipeline-wait.mjs"

echo "=== REQ-005 AC-1: the base merge rules name the id command ==="
CMD="node ravintio-zero/scripts/id-collisions.mjs"
assert_rule rm-advance-mergeable "$CMD" "before any other commit"
assert_rule advance-index-rebuild "$CMD" "node ravintio-zero/scripts/backlog-index.mjs" "commit the result before the push"
assert_rule shp-initiative-pr-number "$CMD"

echo "=== REQ-005 AC-2: the index conflict rule ==="
assert_rule advance-index-conflict \
  "plan/backlog/index.md" \
  "take either side" \
  "node ravintio-zero/scripts/backlog-index.mjs" \
  "Never edit the file by hand"

echo "=== REQ-005 AC-3: the fix works ==="
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
INDEX="$(cd "$ZERO_DIR/scripts" && pwd)/backlog-index.mjs"
add_entry() {
  mkdir -p "plan/backlog/$1"
  printf -- '---\ntitle: "Backlog Entry: %s"\nsummary: "%s"\nstatus: "open"\npriority: "high"\ntheme: "queue"\n---\n# Entry\n\n**Date filed:** 2026-11-10\n' "$1" "$1" > "plan/backlog/$1/entry.md"
  node "$INDEX" > /dev/null
  git add -A
  git commit -q -m "$1"
}
git init -q -b main "$WORK/r"
(
  cd "$WORK/r" || exit 1
  add_entry 0000001-base
  git checkout -q -b feat
  add_entry 0000002-mine
  git checkout -q main
  add_entry 0000003-theirs
  git checkout -q feat
  git merge -q --no-edit main > /dev/null 2>&1
)
assert_contains "plan/backlog/index.md" "$(git -C "$WORK/r" diff --name-only --diff-filter=U)" "REQ-005 AC-3: the index conflicts"
(
  cd "$WORK/r" || exit 1
  git checkout -q --theirs -- plan/backlog/index.md
  node "$INDEX" > /dev/null
  git add plan/backlog/index.md
)
(cd "$WORK/r" && node "$INDEX" --check > /dev/null 2>&1)
assert_equals "0" "$?" "REQ-005 AC-3: the index check passes"

echo "=== REQ-006 AC-3: the renamed title flow ==="
assert_rule icrun-queue "**Chart title:**"
assert_rule rm-advance-rename-title \
  '**Chart title:** {title}' \
  "initiative-queue.mjs check" \
  "I-D Advance: Blocked:" \
  "writes the title into the chart row" \
  "clears the item only after"
assert_rule orc-init-queue-item '**Chart title:** {title}' "before you clear the item"

echo "=== the pack trees match ==="
if [ -d "$REPO_TOP/src" ] && [ -d "$REPO_TOP/ravintio-zero" ]; then
  for f in standards/roadmap-standards.md skills/ravintio-ship/SKILL.md skills/ravintio-initiative/SKILL.md; do
    assert_equals "same" "$(cmp -s "$REPO_TOP/src/ravintio-zero/$f" "$REPO_TOP/ravintio-zero/$f" && echo same || echo differ)" "REQ-003 AC-3: $f matches"
  done
fi

assert_contains "rm-advance-pipeline-wait" "$(cat "$STD")" "REQ-003 AC-3: the standards hold the anchor"

print_summary
