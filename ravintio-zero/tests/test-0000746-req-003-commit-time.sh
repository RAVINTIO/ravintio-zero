#!/usr/bin/env bash
# Test: 0000746 req-003 commit-time
# Check 6 of build-log-check.mjs allows 5 seconds of clock skew. A later time
# fails, and the finding names the line, the logged time, and the commit or
# clock time.
# REGRESSION-CANDIDATE: covers the check 6 skew and finding text, tagged for human review

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

CHECK="$SCRIPT_DIR/../scripts/build-log-check.mjs"

TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT
trap 'exit 143' TERM
trap 'exit 130' INT HUP

COMMIT="2026-10-28T12:45:00Z"

# block <n> <name> <start> <end> <wall>: one closed phase block.
block() {
  printf '### P%s: %s\n\n| Field | Value |\n|-------|-------|\n| Start | `%s` |\n| End | `%s` |\n| Wall clock | `%s` |\n| Model tier | primary |\n\n' "$1" "$2" "$3" "$4" "$5"
  printf 'Complete: P%s (%s)\n\n' "$1" "$4"
}
# log <file> [time]...: a complete log. Each time adds one note line to the P4 block.
log() {
  local out="$1" d="2026-10-28" t
  shift
  {
    printf '# Build Log\n\n## Phase Log\n\n'
    block 0 Discovery "${d}T12:00:00Z" "${d}T12:03:00Z" 3
    block 1 Plan "${d}T12:03:00Z" "${d}T12:10:00Z" 7
    block 2 Implement "${d}T12:10:00Z" "${d}T12:30:00Z" 20
    block 3 "Validate and Accept" "${d}T12:30:00Z" "${d}T12:40:00Z" 10
    block 4 Ship "${d}T12:40:00Z" "${d}T12:45:00Z" 5
    for t in "$@"; do printf 'Note: probe at %s\n\n' "$t"; done
    printf '## Summary\n\n| Metric | Value |\n|--------|-------|\n| Total phases completed | `5` |\n| Total wall clock | `45` |\n'
  } > "$out"
}
# commit_log <repo>: commits build-log.md at $COMMIT. The author date is earlier,
# so a check that reads the author time fails the passing case.
commit_log() {
  git init -q "$1"
  git -C "$1" add build-log.md
  GIT_COMMITTER_DATE="$COMMIT" GIT_AUTHOR_DATE="2026-10-28T11:00:00Z" \
    git -C "$1" -c user.name=t -c user.email=t@example.com -c commit.gpgsign=false \
    -c core.hooksPath=/dev/null commit -qm base
}
# repo <name> [time]...: a repository with one committed log. Prints the log path.
repo() {
  local dir="$TMP/$1"
  shift
  mkdir -p "$dir"
  log "$dir/build-log.md" "$@"
  commit_log "$dir"
  printf '%s\n' "$dir/build-log.md"
}
run_check() { OUT=$(node "$CHECK" "$1" 2>&1); CODE=$?; }
# line_of <file> <time>: the number of the note line that holds the time.
line_of() { grep -n "^Note: probe at $2\$" "$1" | cut -d: -f1; }
# iso_from_now <seconds>: an ISO time without milliseconds.
iso_from_now() {
  node -e 'console.log(new Date(Date.now() + Number(process.argv[1]) * 1000).toISOString().replace(/\.\d{3}Z$/, "Z"))' "$1"
}
# assert_clock_finding <file> <time> <message>: one finding that names the line,
# the logged time, and the clock time.
assert_clock_finding() {
  local n re count
  n="$(line_of "$1" "$2")"
  re="P4: time $2 on line $n is later than the clock \([0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z\)\$"
  count="$(printf '%s\n' "$OUT" | grep -cE "$re")"
  assert_equals "1" "$count" "$3"
  [ "$count" = "1" ] || { echo "        pattern:  $re"; echo "        output:   $OUT"; }
}

echo ""
echo "=== req-003 AC-1: a time 60 seconds after its commit fails ==="
F="$(repo ac1 2026-10-28T12:46:00Z)"
run_check "$F"
assert_equals "1" "$CODE" "req-003 AC-1: a line 60 seconds after its commit exits 1"
assert_contains "time 2026-10-28T12:46:00Z on line $(line_of "$F" 2026-10-28T12:46:00Z) is later than" "$OUT" \
  "req-003 AC-1: the finding is for that line"

echo ""
echo "=== req-003 AC-1: a time 6 seconds after its commit fails ==="
F="$(repo ac1-edge 2026-10-28T12:45:06Z)"
run_check "$F"
assert_equals "1" "$CODE" "req-003 AC-1: a line 6 seconds after its commit exits 1"
assert_contains "time 2026-10-28T12:45:06Z on line $(line_of "$F" 2026-10-28T12:45:06Z) is later than" "$OUT" \
  "req-003 AC-1: the finding is for the line past the skew"

echo ""
echo "=== req-003 AC-2: times before, at, and 5 seconds after the commit pass ==="
F="$(repo ac2 2026-10-28T12:44:00Z "$COMMIT" 2026-10-28T12:45:05Z)"
run_check "$F"
assert_equals "0" "$CODE" "req-003 AC-2: committed times within the skew exit 0"
assert_contains "build-log-check: clean" "$OUT" "req-003 AC-2: the complete log is clean"

echo ""
echo "=== req-003 AC-3: the finding names the line, the logged time, and the commit time ==="
F="$(repo ac3 2026-10-28T12:45:05Z 2026-10-28T12:46:00Z)"
run_check "$F"
N="$(line_of "$F" 2026-10-28T12:46:00Z)"
assert_contains "P4: time 2026-10-28T12:46:00Z on line $N is later than the commit that adds it ($COMMIT)" "$OUT" \
  "req-003 AC-3: the finding names both times"
assert_contains "build-log-check: 1 finding(s)" "$OUT" "req-003 AC-3: only the line past the skew has a finding"

echo ""
echo "=== req-003 AC-3: an uncommitted line is compared with the clock ==="
F="$(repo uncommitted)"
SOON="$(iso_from_now 45)"
log "$F" "$SOON"
run_check "$F"
assert_equals "1" "$CODE" "req-003 AC-3: an uncommitted line 45 seconds ahead of the clock exits 1"
assert_clock_finding "$F" "$SOON" "req-003 AC-3: the uncommitted line finding names the clock time"

echo ""
echo "=== req-003 AC-3: a log outside git is compared with the clock ==="
mkdir -p "$TMP/nogit"
F="$TMP/nogit/build-log.md"
SOON="$(iso_from_now 45)"
log "$F" "$SOON"
OUT=$(GIT_CEILING_DIRECTORIES="$TMP" node "$CHECK" "$F" 2>&1); CODE=$?
assert_equals "1" "$CODE" "req-003 AC-3: a line 45 seconds ahead of the clock outside git exits 1"
assert_clock_finding "$F" "$SOON" "req-003 AC-3: the finding outside git names the clock time"

echo ""
echo "=== req-003 AC-2: an uncommitted line at the current clock passes ==="
F="$(repo uncommitted-now)"
log "$F" "$(iso_from_now 0)"
run_check "$F"
assert_equals "0" "$CODE" "req-003 AC-2: an uncommitted line at the clock exits 0"

print_summary
