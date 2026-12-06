#!/usr/bin/env bash
# Tests for feature 0000840-driver-watcher-report-stops, req-002.
#
# initiative-status.mjs lists the driver stop record as a live stop.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

STATUS="$SCRIPT_DIR/../scripts/initiative-status.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio_840_002_XXXXXX")"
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

# record <root> <step> <json>: writes plan/.initiative-logs/step-{n}.stop.json.
record() { printf '%s\n' "$3" > "$1/plan/.initiative-logs/step-$2.stop.json"; }

echo ""
echo "=== AC-1: a record shows as a stop ==="
R="$(make_repo a 2 merged running pending)"
control "$R" 2 running
wt_log "$R" 2 "10:01 P2 Implement: Started"
record "$R" 2 '{"featureId":"0000002-feat-2","line":"P2 Implement: Blocked: rewritten away","resolved":0}'
run "$R"
assert_exit_zero "$CODE" "AC-1: exits 0"
assert_contains "I-C Run: status: stopped step 2" "$OUT" "AC-1: stopped line"
assert_contains "I-C Run: status: stop step 2: P2 Implement: Blocked: rewritten away" "$OUT" "AC-1: stop line"
assert_not_contains "running step 2" "$OUT" "AC-1: no running line"
assert_equals "" "$(find "$R" -name '*.tmp' -type f)" "AC-1: writes no file"

echo ""
echo "=== AC-1b: a record and the log do not list the same stop twice ==="
wt_log "$R" 2 "10:02 P2 Implement: Blocked: rewritten away"
run "$R"
assert_equals "1" "$(printf '%s\n' "$OUT" | grep -c 'stop step 2: ')" "AC-1b: one stop line per text"

echo ""
echo "=== AC-2: a cleared record shows nothing ==="
R="$(make_repo b 2 merged running pending)"
control "$R" 2 running
wt_log "$R" 2 "- Resolved: fixed"
record "$R" 2 '{"featureId":"0000002-feat-2","line":"P2 Implement: Blocked: old","resolved":0}'
run "$R"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-2: running line"
assert_contains "I-C Run: status: no live stops" "$OUT" "AC-2: no live stops"
record "$R" 2 '{"featureId":"0000002-feat-2","line":"P2 Implement: Blocked: old","resolved":1}'
run "$R"
assert_contains "I-C Run: status: stopped step 2" "$OUT" "AC-2: an equal count keeps the stop"

echo ""
echo "=== AC-3: a bad record adds no stop ==="
R="$(make_repo c 2 merged running pending)"
control "$R" 2 running
record "$R" 2 '{not json'
run "$R"
assert_exit_zero "$CODE" "AC-3: malformed record exits 0"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-3: malformed record leaves the step running"
assert_contains "I-C Run: status: no live stops" "$OUT" "AC-3: malformed record adds no stop"
record "$R" 2 '{"featureId":"0000009-other","line":"P2 Implement: Blocked: other","resolved":0}'
run "$R"
assert_contains "I-C Run: status: no live stops" "$OUT" "AC-3: another feature adds no stop"
rm "$R/plan/.initiative-logs/step-2.stop.json"
record "$R" 2 '{"featureId":"0000002-feat-2","line":"P2 Implement: Blocked: real","resolved":0}'
mv "$R/plan/.initiative-logs/step-2.stop.json" "$WORK/real.json"
ln -s "$WORK/real.json" "$R/plan/.initiative-logs/step-2.stop.json"
run "$R"
assert_exit_zero "$CODE" "AC-3: symlinked record exits 0"
assert_contains "I-C Run: status: running step 2" "$OUT" "AC-3: symlinked record leaves the step running"
assert_not_contains "Blocked: real" "$OUT" "AC-3: symlinked record adds no stop"
assert_not_contains "refused" "$OUT" "AC-3: symlinked record prints no error"

print_summary
