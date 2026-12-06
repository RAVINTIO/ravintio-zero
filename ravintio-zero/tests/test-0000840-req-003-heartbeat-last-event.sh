#!/usr/bin/env bash
# Tests for feature 0000840, REQ-003: the watcher heartbeat quotes the last event line.
#
# Each case builds a repo with a chart, a held lock, and one build log. The watcher runs with
# --once and prints one heartbeat. The suite covers the serial path and the concurrent path.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WATCH="$SCRIPT_DIR/../scripts/initiative-watch.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio-t840-003.XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com
export RAVINTIO_WATCH_PS="$WORK/no-ps.sh"
printf '#!/usr/bin/env bash\nexit 0\n' > "$RAVINTIO_WATCH_PS"
chmod +x "$RAVINTIO_WATCH_PS"

# make_repo <name>: a chart with step 1 at position 1, a held lock, and one step log.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d/plan/current-initiative" "$d/plan/.initiative-logs" "$d/plan/current"
  {
    printf '# Initiative: demo\n\n**Branch:** initiative/0000050-demo\n**Status:** active\n**Position:** 1\n**Concurrency:** 2\n\n## Steps\n\n'
    printf '| Step | Feature id | Title | Bump | Version | Status | Lane | After |\n'
    printf '|------|------------|-------|------|---------|--------|------|-------|\n'
    printf '| 1 | 0000051-s1 | Step 1 | minor | | pending | a | |\n'
  } > "$d/plan/current-initiative/initiative.md"
  printf '{"type":"system"}\n' > "$d/plan/.initiative-logs/step-1.log"
  : > "$d/plan/.initiative-runner.lock"
  git -C "$d" init -q
  git -C "$d" add -A
  git -C "$d" commit -q -m "first commit"
  echo "$d"
}

# write_filled <file>: a log with events, then an unfilled summary table.
write_filled() {
  {
    printf '# Build log\n\n### P2: Implement\n\n- RED: unit-a (08:40)\n- Lint: living-docs ... (08:45)\n\n'
    printf -- '---\n\n## Summary (filled at ship, P4)\n\n'
    printf '| Measure | Value |\n|---------|-------|\n| Tests | |\n| Commits | |\n'
  } > "$1"
}

watch() {
  OUT="$(node "$WATCH" --root "$1" --once "${@:2}" 2>&1)"
  CODE=$?
}

heartbeat() { printf '%s\n' "$OUT" | grep 'I-C Run: heartbeat:'; }

echo ""
echo "=== REQ-003 AC-1: a filled log with an unfilled summary quotes the last event ==="
R="$(make_repo serial-filled)"
write_filled "$R/plan/current/build-log.md"
watch "$R"
assert_exit_zero "$CODE" "AC-1: exits 0"
assert_contains 'last "- Lint: living-docs ... (08:45)"' "$(heartbeat)" "AC-1: quotes the Lint line"
assert_not_contains "Commits" "$(heartbeat)" "AC-1: quotes no summary row"

echo ""
echo "=== REQ-003 AC-1: the concurrent path uses the same rule ==="
R="$(make_repo conc-filled)"
mkdir -p "$R/plan/.initiative-control/step-1" "$R/plan/.initiative-worktrees/step-1/plan/current"
printf '999999\n' > "$R/plan/.initiative-control/step-1/running"
write_filled "$R/plan/.initiative-worktrees/step-1/plan/current/build-log.md"
watch "$R"
assert_contains 'step 1, phase P2, last "- Lint: living-docs ... (08:45)"' "$(heartbeat)" "AC-1: quotes the Lint line"

echo ""
echo "=== REQ-003 AC-2: a log with no summary quotes the last event line ==="
R="$(make_repo serial-nosummary)"
printf '# Build log\n\n### P2: Implement\n\n- RED: unit-a (08:40)\n- GREEN: unit-a (08:50)\n\nsome trailing prose\n' > "$R/plan/current/build-log.md"
watch "$R"
assert_contains 'last "- GREEN: unit-a (08:50)"' "$(heartbeat)" "AC-2: quotes the last dash line"
R="$(make_repo conc-nosummary)"
mkdir -p "$R/plan/.initiative-control/step-1" "$R/plan/.initiative-worktrees/step-1/plan/current"
printf '999999\n' > "$R/plan/.initiative-control/step-1/running"
printf '### P2: Implement\n- GREEN: unit-a (08:50)\nprose\n' > "$R/plan/.initiative-worktrees/step-1/plan/current/build-log.md"
watch "$R"
assert_contains 'last "- GREEN: unit-a (08:50)"' "$(heartbeat)" "AC-2: the concurrent path quotes the last dash line"

echo ""
echo "=== REQ-003 AC-3: a log with no event line quotes the last non-empty line ==="
R="$(make_repo serial-noevent)"
printf '# Build log\n\n### P1: Plan\n\nfirst prose\nlast prose\n\n' > "$R/plan/current/build-log.md"
watch "$R"
assert_contains 'last "last prose"' "$(heartbeat)" "AC-3: quotes the last non-empty line"

echo ""
echo "=== REQ-003 AC-4: the age uses the later of the event time and the file time ==="
R="$(make_repo serial-age)"
printf '# Build log\n\n### P2: Implement\n\n- Lint: living-docs (11:50)\n' > "$R/plan/current/build-log.md"
touch -t 202612060900 "$R/plan/current/build-log.md"
watch "$R" --now 2026-12-06T12:00:00
assert_contains "last change 10 minutes ago" "$(heartbeat)" "AC-4: the event time wins over an older file time"
printf '# Build log\n\n### P2: Implement\n\n- Lint: living-docs (08:00)\n' > "$R/plan/current/build-log.md"
touch -t 202612061145 "$R/plan/current/build-log.md"
watch "$R" --now 2026-12-06T12:00:00
assert_contains "last change 15 minutes ago" "$(heartbeat)" "AC-4: the file time wins over an older event time"

print_summary
