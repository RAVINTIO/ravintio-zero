#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, req-001.
#
# initiative-status.mjs prints "stopped step {n}" for a running step with an open stop.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

STATUS="$SCRIPT_DIR/../scripts/initiative-status.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio_840_001_XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

# make_repo <name> <position> <status...>: a chart with one step per status word, steps 1..n.
make_repo() {
  local d="$WORK/$1" pos="$2" n=0 s; shift 2
  mkdir -p "$d/plan/current-initiative" "$d/plan/.initiative-control" "$d/plan/.initiative-logs"
  {
    printf -- '---\nstatus: active\nposition: %s\n---\n# Initiative\n\n## Steps\n\n' "$pos"
    printf '| Step | Feature id | Title | Bump | Version | Status |\n|---|---|---|---|---|---|\n'
    for s in "$@"; do
      n=$((n + 1))
      printf '| %s | %07d-feat-%s | Title %s | minor | 1.%s.0 | %s |\n' "$n" "$n" "$n" "$n" "$n" "$s"
    done
  } > "$d/plan/current-initiative/initiative.md"
  echo "$d"
}

control() { mkdir -p "$1/plan/.initiative-control/step-$2"; printf '%s\n' "${4:-}" > "$1/plan/.initiative-control/step-$2/$3"; }
wt_log() { mkdir -p "$1/plan/.initiative-worktrees/step-$2/plan/current"; printf '%s\n' "$3" >> "$1/plan/.initiative-worktrees/step-$2/plan/current/build-log.md"; }
run() { local root="$1"; shift; OUT="$(node "$STATUS" --root "$root" "$@" 2>&1)"; CODE=$?; }

echo ""
echo "=== AC-1: an open stop reads as stopped ==="
R="$(make_repo a 2 merged running pending)"
control "$R" 2 running
wt_log "$R" 2 "10:01 P2 Implement: Blocked: x"
run "$R"
assert_exit_zero "$CODE" "AC-1: exits 0"
assert_contains "I-C Run: status: stopped step 2" "$OUT" "AC-1: stopped line"
assert_contains "I-C Run: status: stop step 2: " "$OUT" "AC-1: stop line"
assert_not_contains "running step 2" "$OUT" "AC-1: no running line"
assert_contains "running 1, pending 1 of 3, stopped 1" "$OUT" "AC-1: counts line reports the stopped count"

echo ""
echo "=== AC-2: a later Resolved line clears the stop ==="
wt_log "$R" 2 "10:05 P2 Implement: Resolved: fixed"
run "$R"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-2: running line"
assert_contains "I-C Run: status: no live stops" "$OUT" "AC-2: no live stops"
assert_not_contains "stopped step" "$OUT" "AC-2: no stopped line"
assert_contains "pending 1 of 3, stopped 0" "$OUT" "AC-2: stopped count is 0"

echo ""
echo "=== AC-3: a bulleted stop line counts ==="
R="$(make_repo b 2 merged running pending)"
control "$R" 2 running
wt_log "$R" 2 "- 10:12 P2 Implement: Blocked: x"
run "$R"
assert_contains "I-C Run: status: stopped step 2" "$OUT" "AC-3: stopped line"
assert_not_contains "running step 2" "$OUT" "AC-3: no running line"

echo ""
echo "=== AC-4: a bulleted Resolved line clears the stop ==="
wt_log "$R" 2 "* 10:15 P2 Implement: Resolved: fixed"
run "$R"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-4: running line"

print_summary
