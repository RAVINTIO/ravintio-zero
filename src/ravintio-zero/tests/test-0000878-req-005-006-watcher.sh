#!/usr/bin/env bash
# Tests for feature 0000878-stop-lines-and-the-step-lifecycle, req-005 and req-006.
#
# req-005: the watcher relays a phase event once. A rewritten Complete: or Resolved: line, with a
# new time or new wording, prints no second event.
# req-006: the heartbeat names a suite that runs in the step worktree. A stub ps lists the
# processes and a stub lsof reports each process folder.
#
# The req-005 cases run the watcher in the background with --poll-ms. They wait on watcher output
# and never on a fixed time.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WATCH="$SCRIPT_DIR/../scripts/initiative-watch.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio-t878-005.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
WATCH_PID=""
WAIT_SECONDS=60
stop_watch() {
  [ -n "$WATCH_PID" ] || return 0
  kill "$WATCH_PID" 2>/dev/null
  wait "$WATCH_PID" 2>/dev/null
  WATCH_PID=""
}
trap 'stop_watch; rm -rf "$WORK"' EXIT
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com

# make_repo <name>: a repository with an active initiative, one running step, and a build log.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d/plan/current-initiative" "$d/plan/.initiative-logs" "$d/plan/.initiative-control/step-1" \
    "$d/plan/.initiative-worktrees/step-1/plan/current"
  {
    printf '# Initiative: demo\n\n**Branch:** initiative/0000050-demo\n**Status:** active\n**Position:** 1\n**Concurrency:** 2\n\n## Steps\n\n'
    printf '| Step | Feature id | Title | Bump | Version | Status | Lane | After |\n'
    printf '|------|------------|-------|------|---------|--------|------|-------|\n'
    printf '| 1 | 0000051-s1 | Step 1 | minor | | pending | a | |\n'
  } > "$d/plan/current-initiative/initiative.md"
  echo 1234 > "$d/plan/.initiative-control/step-1/running"
  printf '{"type":"system"}\n' > "$d/plan/.initiative-logs/step-1.log"
  printf '# Build log\n\n### P0: Discovery\n\n- P0 Discovery: Complete: old brief\n\n## Summary (filled at ship, P4)\n\n| Measure | Value |\n|---------|-------|\n| Tests | |\n' \
    > "$d/plan/.initiative-worktrees/step-1/plan/current/build-log.md"
  : > "$d/plan/.initiative-runner.lock"
  git -C "$d" init -q
  git -C "$d" add -A
  git -C "$d" commit -q -m "first commit"
  echo "$d"
}

step_log() { echo "$1/plan/.initiative-worktrees/step-1/plan/current/build-log.md"; }

# insert_above_summary <log> <line>...: replaces the log atomically, with the lines inserted.
insert_above_summary() {
  local log="$1"
  shift
  printf '%s\n' "$@" > "$WORK/insert.txt"
  awk -v add="$WORK/insert.txt" '
    /^## Summary/ { while ((getline line < add) > 0) print line; close(add) }
    { print }
  ' "$log" > "$log.tmp"
  mv -f "$log.tmp" "$log"
}

# replace_line <log> <old> <new>: replaces one line, atomically.
replace_line() {
  awk -v old="$2" -v new="$3" '$0 == old { print new; next } { print }' "$1" > "$1.tmp"
  mv -f "$1.tmp" "$1"
}

start_watch() {
  OUT_FILE="$2"
  : > "$OUT_FILE"
  node "$WATCH" --root "$1" --poll-ms 100 > "$OUT_FILE" 2>&1 &
  WATCH_PID=$!
}

has_text() {
  local text
  for text in "$@"; do
    grep -qF -- "$text" "$OUT_FILE" || return 1
  done
}

count_text() { grep -F "I-C Run: event:" "$OUT_FILE" | grep -cF -- "$1"; }

wait_for() {
  local deadline=$((SECONDS + WAIT_SECONDS))
  while :; do
    "$@" && return 0
    if ! kill -0 "$WATCH_PID" 2>/dev/null; then
      "$@"
      return
    fi
    [ "$SECONDS" -lt "$deadline" ] || return 1
    sleep 0.1
  done
}

echo ""
echo "=== req-005 AC-1: a rewritten Complete line prints once ==="
R="$(make_repo ev)"
start_watch "$R" "$WORK/ev.out"
up=no
wait_for has_text "I-C Run: heartbeat: step 1, phase P0" && up=yes
assert_equals "yes" "$up" "AC-1: the watcher prints a first heartbeat"
insert_above_summary "$(step_log "$R")" "- P4 Ship: Complete: a"
wait_for has_text "P4 Ship: Complete: a"
replace_line "$(step_log "$R")" "- P4 Ship: Complete: a" "- 15:34 P4 Ship: Complete: b"
insert_above_summary "$(step_log "$R")" "- P5 Done: Complete: sentinel"
wait_for has_text "P5 Done: Complete: sentinel"
assert_equals "1" "$(count_text "P4 Ship: Complete:")" "AC-1: the P4 event prints once"

echo ""
echo "=== req-005 AC-2: a reworded Resolved line prints once ==="
insert_above_summary "$(step_log "$R")" "- P2 Implement: Resolved: x"
wait_for has_text "P2 Implement: Resolved: x"
replace_line "$(step_log "$R")" "- P2 Implement: Resolved: x" "- 13:08 P2 Implement: Resolved: reworded x"
insert_above_summary "$(step_log "$R")" "- P6 Done: Complete: sentinel two"
wait_for has_text "P6 Done: Complete: sentinel two"
assert_equals "1" "$(count_text "P2 Implement: Resolved:")" "AC-2: the Resolved event prints once"

echo ""
echo "=== req-005 AC-3: a new phase still prints ==="
insert_above_summary "$(step_log "$R")" "- P1 Plan: Complete: plan written"
wait_for has_text "P1 Plan: Complete: plan written"
assert_equals "1" "$(count_text "P1 Plan: Complete:")" "AC-3: the P1 event prints"
stop_watch

# --- req-006 ---------------------------------------------------------------
export RAVINTIO_WATCH_PS="$WORK/stub-ps.sh"
export RAVINTIO_WATCH_LSOF="$WORK/stub-lsof.sh"
export STUB_PS_OUT="$WORK/ps-out.txt"
cat > "$RAVINTIO_WATCH_PS" <<'STUB'
#!/usr/bin/env bash
cat "$STUB_PS_OUT"
STUB
# The stub lsof prints the folder in STUB_CWD in the -Fn format.
cat > "$RAVINTIO_WATCH_LSOF" <<'STUB'
#!/usr/bin/env bash
printf 'p%s\nfcwd\nn%s\n' "4242" "$STUB_CWD"
STUB
chmod +x "$RAVINTIO_WATCH_PS" "$RAVINTIO_WATCH_LSOF"

heartbeat() { node "$WATCH" --root "$1" --once 2>&1 | grep 'I-C Run: heartbeat:'; }

echo ""
echo "=== req-006 AC-1: a suite in the step worktree is named ==="
R="$(make_repo hb)"
printf '  4242 bash ravintio-zero/tests/run-tests.sh\n  1 /sbin/launchd\n' > "$STUB_PS_OUT"
HB="$(STUB_CWD="$R/plan/.initiative-worktrees/step-1" heartbeat "$R")"
assert_contains "suite running full suite" "$HB" "AC-1: the heartbeat names the suite"

echo ""
echo "=== req-006: a suite file name is named ==="
printf '  4242 bash ravintio-zero/tests/test-0000878-x.sh\n' > "$STUB_PS_OUT"
HB="$(STUB_CWD="$R/plan/.initiative-worktrees/step-1/src" heartbeat "$R")"
assert_contains "suite running test-0000878-x.sh" "$HB" "AC-1: a folder below the worktree counts"

echo ""
echo "=== req-006 AC-2: a suite in another folder is skipped ==="
printf '  4242 bash ravintio-zero/tests/run-tests.sh\n' > "$STUB_PS_OUT"
HB="$(STUB_CWD="$WORK/elsewhere" heartbeat "$R")"
assert_not_contains "suite running" "$HB" "AC-2: no suite part"

echo ""
echo "=== req-006 AC-3: a clean-clone suite is still named ==="
mkdir -p "$R/plan/.initiative-worktrees/step-1/.t/ravintio-clean-clone-xyz"
printf '  4242 node %s/plan/.initiative-worktrees/step-1/.t/ravintio-clean-clone-xyz/run-tests.sh test-a.sh\n' "$R" > "$STUB_PS_OUT"
HB="$(STUB_CWD="$WORK/elsewhere" heartbeat "$R")"
assert_contains "suite running test-a.sh, " "$HB" "AC-3: the clean-clone suite is named"

print_summary
