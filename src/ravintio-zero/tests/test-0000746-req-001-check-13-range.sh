#!/usr/bin/env bash
# Test: 0000746 req-001 check-13-range
# build-log-check.mjs check 13 reads the step's own commits. A commit that reaches
# the branch through a merge of the base branch never counts as a phase artefact.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
CHECK="$ZERO_DIR/scripts/build-log-check.mjs"

TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT
trap 'exit 143' TERM
trap 'exit 130' INT
trap 'exit 129' HUP

commit_at() { (cd "$1" && git add -A && GIT_AUTHOR_DATE="$2" GIT_COMMITTER_DATE="$2" \
  git -c user.email=t@example.com -c user.name=t -c commit.gpgsign=false -c core.hooksPath=/dev/null commit -q -m "$3"); }
merge_at() { (cd "$1" && GIT_AUTHOR_DATE="$2" GIT_COMMITTER_DATE="$2" \
  git -c user.email=t@example.com -c user.name=t -c commit.gpgsign=false -c core.hooksPath=/dev/null merge -q --no-ff -m "merge base" base); }

write_log() {
  printf '# Build Log\n\n## Phase Log\n\n### P2: Implement\n\n| Field | Value |\n|-------|-------|\n| Start | `2026-11-10T12:10:00Z` |\n| End | `2026-11-10T12:30:00Z` |\n| Wall clock | `20` |\n\nComplete: P2 (2026-11-10T12:30:00Z)\n' > "$1"
}

# world <name> <base-date> <own-date>: the step branch adds the log at 12:05.
# The base branch commits code at <base-date>, outside that branch. An empty
# <own-date> gives the step no artefact commit of its own. Otherwise the step
# commits its own code at <own-date>. The step merges the base branch at 13:10.
# The log holds "Complete: P2" at 12:30.
world() {
  local r="$TMP/$1"
  mkdir -p "$r/plan/current"
  git -C "$r" init -q -b base
  printf 'root\n' > "$r/README.md"
  commit_at "$r" 2026-11-10T11:00:00Z "root"
  git -C "$r" checkout -q -b step
  write_log "$r/plan/current/build-log.md"
  commit_at "$r" 2026-11-10T12:05:00Z "add the log"
  git -C "$r" checkout -q base
  printf 'base\n' > "$r/base-change.js"
  commit_at "$r" "$2" "base change"
  git -C "$r" checkout -q step
  if [ -n "$3" ]; then
    printf 'own\n' > "$r/own-code.js"
    commit_at "$r" "$3" "own code"
  fi
  merge_at "$r" 2026-11-10T13:10:00Z
}
run_check() { OUT=$(node "$CHECK" "$1/plan/current/build-log.md" 2>&1); }
# merged_count <name>: 1 when the base commit reached the step branch.
merged_count() { git -C "$TMP/$1" log --format=%s step | grep -c '^base change$'; }

echo "=== req-001 AC-1: a merged base commit gives no finding ==="
world merged 2026-11-10T13:00:00Z ""
run_check "$TMP/merged"
assert_equals "1" "$(merged_count merged)" "req-001 AC-1: the world holds the merged base commit"
assert_contains "build-log-check:" "$OUT" "req-001 AC-1: the check runs to its report"
assert_not_contains "Early Complete" "$OUT" "req-001 AC-1: the merged base commit gives no Early Complete finding"

echo "=== req-001 AC-2: a merged base commit does not hide an early line ==="
world hidden 2026-11-10T12:20:00Z 2026-11-10T13:00:00Z
run_check "$TMP/hidden"
assert_equals "1" "$(merged_count hidden)" "req-001 AC-2: the world holds the merged base commit"
assert_contains "Early Complete: P2" "$OUT" "req-001 AC-2: the own commit after the Complete time gives the finding"
assert_contains "first artefact commit at 2026-11-10T13:00:00Z" "$OUT" "req-001 AC-2: the finding dates the step's own commit"

print_summary
