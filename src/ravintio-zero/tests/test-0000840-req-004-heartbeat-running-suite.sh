#!/usr/bin/env bash
# Tests for feature 0000840, REQ-004: the watcher heartbeat flags a running suite.
#
# A stub ps, named by RAVINTIO_WATCH_PS, lists the processes. The watcher runs with --once and
# prints one heartbeat. The suite covers the serial path and the concurrent path.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WATCH="$SCRIPT_DIR/../scripts/initiative-watch.mjs"
SKILL="$SCRIPT_DIR/../skills/ravintio-initiative/SKILL.md"
[ -f "$SKILL" ] || SKILL="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)/ravintio-zero/skills/ravintio-initiative/SKILL.md"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio-t840-004.XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com

# The stub prints the file named by STUB_PS_OUT and records its arguments.
export RAVINTIO_WATCH_PS="$WORK/stub-ps.sh"
export STUB_PS_OUT="$WORK/ps-out.txt"
export STUB_PS_ARGS="$WORK/ps-args.txt"
cat > "$RAVINTIO_WATCH_PS" <<'STUB'
#!/usr/bin/env bash
printf '%s\n' "$*" > "$STUB_PS_ARGS"
cat "$STUB_PS_OUT"
STUB
chmod +x "$RAVINTIO_WATCH_PS"

# make_repo <name>: a chart with step 1 at position 1, a held lock, and a filled build log.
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
  printf '# Build log\n\n### P2: Implement\n\n- RED: unit-a (08:40)\n' > "$d/plan/current/build-log.md"
  : > "$d/plan/.initiative-runner.lock"
  git -C "$d" init -q
  git -C "$d" add -A
  git -C "$d" commit -q -m "first commit"
  echo "$d"
}

watch() {
  OUT="$(node "$WATCH" --root "$1" --once "${@:2}" 2>&1)"
  CODE=$?
}

heartbeat() { printf '%s\n' "$OUT" | grep 'I-C Run: heartbeat:'; }

# A time three hours after the real clock, so a folder made now reads as about 180 minutes old.
LATER="$(node -e 'process.stdout.write(new Date(Date.now() + 3 * 3600000).toISOString())')"

echo ""
echo "=== REQ-004 AC-1: a suite runs under the step clean-clone folder ==="
R="$(make_repo serial-run)"
mkdir -p "$R/.t/ravintio-clean-clone-abc123"
printf '  4242 node %s/.t/ravintio-clean-clone-abc123/ravintio-zero/tests/run-tests.sh test-0000840-req-004-x.sh\n  1 /sbin/launchd\n' "$R" > "$STUB_PS_OUT"
watch "$R" --now "$LATER"
assert_exit_zero "$CODE" "AC-1: exits 0"
assert_contains "suite running test-0000840-req-004-x.sh, 1" "$(heartbeat)" "AC-1: names the suite file and an age"
assert_contains ' minutes' "$(heartbeat)" "AC-1: gives the age in minutes"
assert_contains 'last "- RED: unit-a (08:40)"' "$(heartbeat)" "AC-1: keeps the quoted event"
assert_equals "-axo pid=,command=" "$(cat "$STUB_PS_ARGS")" "AC-1: calls ps with one argument array"

echo ""
echo "=== REQ-004 AC-1: a process with no suite file reads as the full suite ==="
printf '  4242 node %s/.t/ravintio-clean-clone-abc123/ravintio-zero/tests/run-tests.sh\n' "$R" > "$STUB_PS_OUT"
watch "$R"
assert_contains "suite running full suite, " "$(heartbeat)" "AC-1: says full suite"

echo ""
echo "=== REQ-004 AC-1: the concurrent path flags the suite of its own step ==="
R="$(make_repo conc-run)"
mkdir -p "$R/plan/.initiative-control/step-1" "$R/plan/.initiative-worktrees/step-1/plan/current" "$R/plan/.initiative-worktrees/step-1/.t/ravintio-clean-clone-xyz"
printf '999999\n' > "$R/plan/.initiative-control/step-1/running"
printf '### P2: Implement\n- RED: unit-a (08:40)\n' > "$R/plan/.initiative-worktrees/step-1/plan/current/build-log.md"
printf '  4242 node %s/plan/.initiative-worktrees/step-1/.t/ravintio-clean-clone-xyz/run-tests.sh test-a.sh\n' "$R" > "$STUB_PS_OUT"
watch "$R"
assert_contains "step 1, phase P2" "$(heartbeat)" "AC-1: prints the step heartbeat"
assert_contains "suite running test-a.sh, " "$(heartbeat)" "AC-1: flags the suite"

echo ""
echo "=== REQ-004 AC-2: no suite runs ==="
printf '  1 /sbin/launchd\n  77 node other.js\n' > "$STUB_PS_OUT"
watch "$R"
assert_not_contains "suite running" "$(heartbeat)" "AC-2: no suite text with an unrelated process list"
printf '  4242 node %s/plan/.initiative-worktrees/step-2/.t/ravintio-clean-clone-xyz/run-tests.sh test-a.sh\n' "$R" > "$STUB_PS_OUT"
watch "$R"
assert_not_contains "suite running" "$(heartbeat)" "AC-2: another step suite does not count"
: > "$STUB_PS_OUT"
watch "$R"
assert_not_contains "suite running" "$(heartbeat)" "AC-2: no suite text with an empty process list"

echo ""
echo "=== REQ-004: a quiet log during a suite run is not stale ==="
R="$(make_repo serial-stale)"
touch -t 202001010000 "$R/plan/current/build-log.md"
mkdir -p "$R/.t/ravintio-clean-clone-abc123"
printf '  1 /sbin/launchd\n' > "$STUB_PS_OUT"
watch "$R"
assert_contains "I-C Run: stale:" "$OUT" "control: a quiet log with no suite is stale"
printf '  4242 node %s/.t/ravintio-clean-clone-abc123/run-tests.sh test-a.sh\n' "$R" > "$STUB_PS_OUT"
watch "$R"
assert_not_contains "I-C Run: stale:" "$OUT" "a quiet log during a suite run prints no stale line"
assert_contains "suite running" "$(heartbeat)" "the heartbeat flags the suite"

echo ""
echo "=== REQ-004 AC-3: the skill names the case ==="
TEXT="$(cat "$SKILL")"
assert_contains "quiet log during a suite run is not stale" "$TEXT" "AC-3: the stale rule names a suite run"
assert_contains "suite running" "$TEXT" "AC-3: the rule names the heartbeat text"

print_summary
