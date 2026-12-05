#!/usr/bin/env bash
# Tests for feature 0000735-watcher-relays-every-event, REQ-001: relay inserted events.
#
# A step inserts phase lines above the "## Summary" heading of its build log. The running
# watcher prints each new event line once and prints no older event.
#
# REQ-002: follow the archived step log. Ship moves a concurrent step's build log to an archive
# folder in its worktree. The watcher reads that log, and no archive of another feature.
#
# Each case runs the watcher in the background with the test aid --poll-ms. The suite waits on
# watcher output, never on a fixed time. A wait ends early when the watcher process exits.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WATCH="$SCRIPT_DIR/../scripts/initiative-watch.mjs"
WORK="$(mktemp -d)"
require_workspace "$WORK"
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

# write_log <file> <label>: a build log with one old event and a trailing Summary section.
# The Summary section is longer than any one insert, as in a real build log.
write_log() {
  {
    printf '# Build log\n\n### P0: Discovery\n\n- P0 Discovery: Complete: old brief for %s\n\n' "$2"
    printf '## Summary (filled at ship, P4)\n\n'
    printf '| Measure | Value |\n|---------|-------|\n| Tests | |\n| Commits | |\n| Deviations | |\n| Duration | |\n'
  } > "$1"
}

# make_repo <name>: a repository with an active initiative and a held lock.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d/plan/current-initiative" "$d/plan/.initiative-logs"
  printf 'status: active\nposition: 1\n' > "$d/plan/current-initiative/initiative.md"
  : > "$d/plan/.initiative-runner.lock"
  git -C "$d" init -q
  git -C "$d" add -A
  git -C "$d" commit -q -m "first commit"
  echo "$d"
}

step_log() { echo "$1/plan/.initiative-worktrees/step-$2/plan/current/build-log.md"; }

# add_step <root> <n>: a running step with its worktree build log.
add_step() {
  local log
  log="$(step_log "$1" "$2")"
  mkdir -p "$1/plan/.initiative-control/step-$2" "$(dirname "$log")"
  echo 1234 > "$1/plan/.initiative-control/step-$2/running"
  write_log "$log" "step $2"
}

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

# append_line <log> <line>: replaces the log atomically, with the line at the end.
append_line() {
  { cat "$1"; printf '%s\n' "$2"; } > "$1.tmp"
  mv -f "$1.tmp" "$1"
}

start_watch() {
  OUT_FILE="$2"
  : > "$OUT_FILE"
  node "$WATCH" --root "$1" --poll-ms 100 > "$OUT_FILE" 2>&1 &
  WATCH_PID=$!
}

# The printed lines without their "hh:mm " clock. A line with no clock is dropped.
printed() { sed -nE 's/^[0-2][0-9]:[0-5][0-9] //p' "$OUT_FILE"; }
count_line() { printed | grep -cxF -- "$1"; }
count_events() { printed | grep -c '^I-C Run: event:'; }
count_matching_events() { printed | grep '^I-C Run: event:' | grep -cF -- "$1"; }
count_unclocked() { grep -cvE '^[0-2][0-9]:[0-5][0-9] ' "$OUT_FILE"; }

has_text() {
  local text
  for text in "$@"; do
    grep -qF -- "$text" "$OUT_FILE" || return 1
  done
}

has_lines() {
  local line
  for line in "$@"; do
    [ "$(count_line "$line")" -ge 1 ] || return 1
  done
}

# wait_for <check> <arg>...: polls until the check passes. It fails after WAIT_SECONDS, or at
# once when the watcher process has exited.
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

# --- REQ-001 AC-2 and AC-3: four running steps ---------------------------
echo ""
echo "=== REQ-001 AC-2 and AC-3: four running steps insert phase lines ==="
R="$(make_repo conc)"
for n in 1 2 3 4; do add_step "$R" "$n"; done
start_watch "$R" "$WORK/conc.out"

up=no
wait_for has_text \
  "I-C Run: heartbeat: step 1, phase P0" "I-C Run: heartbeat: step 2, phase P0" \
  "I-C Run: heartbeat: step 3, phase P0" "I-C Run: heartbeat: step 4, phase P0" && up=yes
assert_equals "yes" "$up" "REQ-001 AC-2: the running watcher prints a first heartbeat for four steps"
[ "$up" = yes ] || sed 's/^/        watcher: /' "$OUT_FILE"

# Steps 1 and 2 write list items. Steps 3 and 4 write no bullet.
insert_above_summary "$(step_log "$R" 1)" \
  "- P1 Plan: Complete: step 1 plan written" "- P2 Implement: Question: step 1 which port"
insert_above_summary "$(step_log "$R" 2)" \
  "- P1 Plan: Complete: step 2 plan written" "- P2 Implement: Resolved: step 2 use port two"
insert_above_summary "$(step_log "$R" 3)" \
  "P1 Plan: Complete: step 3 plan written" "P2 Implement: Question: step 3 which file"
insert_above_summary "$(step_log "$R" 4)" \
  "P1 Plan: Complete: step 4 plan written" "P2 Implement: Resolved: step 4 use file four"
append_line "$(step_log "$R" 2)" "- P4 Ship: Blocked: no remote"

EXPECTED=(
  "I-C Run: event: step 1: P1 Plan: Complete: step 1 plan written"
  "I-C Run: event: step 1: P2 Implement: Question: step 1 which port"
  "I-C Run: event: step 2: P1 Plan: Complete: step 2 plan written"
  "I-C Run: event: step 2: P2 Implement: Resolved: step 2 use port two"
  "I-C Run: event: step 3: P1 Plan: Complete: step 3 plan written"
  "I-C Run: event: step 3: P2 Implement: Question: step 3 which file"
  "I-C Run: event: step 4: P1 Plan: Complete: step 4 plan written"
  "I-C Run: event: step 4: P2 Implement: Resolved: step 4 use file four"
)
BLOCKED="I-C Run: event: step 2: P4 Ship: Blocked: no remote"
MARKER="I-C Run: event: step 4: P3 Validate: Complete: marker"

seen=no
[ "$up" = yes ] && wait_for has_lines "${EXPECTED[@]}" "$BLOCKED" && seen=yes
assert_equals "yes" "$seen" "REQ-001 AC-2: every inserted event appears"

# The marker proves that a later pass ran. It goes to step 4, which a pass reads last.
marked=no
if [ "$seen" = yes ]; then
  insert_above_summary "$(step_log "$R" 4)" "P3 Validate: Complete: marker"
  wait_for has_lines "$MARKER" && marked=yes
fi
assert_equals "yes" "$marked" "REQ-001 AC-2: a later pass prints the marker event"
stop_watch

for line in "${EXPECTED[@]}"; do
  assert_equals "1" "$(count_line "$line")" "REQ-001 AC-2: printed once: $line"
done
assert_equals "1" "$(count_line "$BLOCKED")" "REQ-001 AC-3: the bulleted stop prints without its bullet"
assert_equals "1" "$(count_matching_events "Blocked: no remote")" "REQ-001 AC-3: the bulleted stop gets exactly one event line"
assert_equals "0" "$(count_matching_events "old brief")" "REQ-001 AC-1: four steps print no older event"
assert_equals "10" "$(count_events)" "REQ-001 AC-2: eight phase events, one stop, and one marker, and no other event"
assert_equals "0" "$(count_unclocked)" "REQ-001 AC-2: every printed line starts with hh:mm"

# --- REQ-001 AC-1: serial path -------------------------------------------
echo ""
echo "=== REQ-001 AC-1: the serial path prints an inserted line once ==="
R="$(make_repo serial)"
mkdir -p "$R/plan/current"
LOG="$R/plan/current/build-log.md"
write_log "$LOG" "serial"
start_watch "$R" "$WORK/serial.out"

up=no
wait_for has_text "I-C Run: heartbeat: step 1, phase P0" && up=yes
assert_equals "yes" "$up" "REQ-001 AC-1: the running watcher prints a first serial heartbeat"
[ "$up" = yes ] || sed 's/^/        watcher: /' "$OUT_FILE"

insert_above_summary "$LOG" "- P1 Plan: Complete: serial plan written"
INSERTED="I-C Run: event: P1 Plan: Complete: serial plan written"
MARKER="I-C Run: event: P2 Implement: Complete: serial marker"

seen=no
[ "$up" = yes ] && wait_for has_lines "$INSERTED" && seen=yes
assert_equals "yes" "$seen" "REQ-001 AC-1: the inserted serial event appears"

marked=no
if [ "$seen" = yes ]; then
  insert_above_summary "$LOG" "P2 Implement: Complete: serial marker"
  wait_for has_lines "$MARKER" && marked=yes
fi
assert_equals "yes" "$marked" "REQ-001 AC-1: a later serial pass prints the marker event"
stop_watch

assert_equals "1" "$(count_line "$INSERTED")" "REQ-001 AC-1: the inserted serial event prints once"
assert_equals "0" "$(count_matching_events "old brief")" "REQ-001 AC-1: the serial path prints no older event"
assert_equals "2" "$(count_events)" "REQ-001 AC-1: the inserted event, the marker, and no other event"
assert_equals "0" "$(count_unclocked)" "REQ-001 AC-1: every serial line starts with hh:mm"

# --- REQ-001 AC-1: a later serial log of another feature -----------------
echo ""
echo "=== REQ-001 AC-1: a later step's serial log repeats an earlier text ==="
R="$(make_repo serial-next)"
mkdir -p "$R/plan/current"
LOG="$R/plan/current/build-log.md"
printf '# Build Log - 0000001-first\n\n- P4 Ship: Blocked: no remote\n' > "$LOG"
start_watch "$R" "$WORK/serial-next.out"

up=no
wait_for has_text "I-C Run: heartbeat: step 1" && up=yes
assert_equals "yes" "$up" "REQ-001 AC-1: the watcher prints a first heartbeat for the first log"

printf '# Build Log - 0000002-second\n\n- P4 Ship: Blocked: no remote\n' > "$LOG.tmp"
mv -f "$LOG.tmp" "$LOG"
REPEATED="I-C Run: event: P4 Ship: Blocked: no remote"
seen=no
[ "$up" = yes ] && WAIT_SECONDS=10 && wait_for has_lines "$REPEATED" && seen=yes
WAIT_SECONDS=60
assert_equals "yes" "$seen" "REQ-001 AC-1: the second step's repeated stop prints"
stop_watch
assert_equals "1" "$(count_line "$REPEATED")" "REQ-001 AC-1: the repeated stop prints once"

# --- REQ-002: follow the archived step log -------------------------------
FEATURE="0000051-s1"

# write_chart <root>: a chart that gives steps 1 and 2 their feature ids.
write_chart() {
  {
    printf '# Initiative: demo\n\n**Status:** active\n**Position:** 1\n**Concurrency:** 2\n\n## Steps\n\n'
    printf '| Step | Feature id | Title | Bump | Version | Status | Lane | After |\n'
    printf '|------|------------|-------|------|---------|--------|------|-------|\n'
    printf '| 1 | %s | Step 1 | minor | | running | a | |\n' "$FEATURE"
    printf '| 2 | 0000052-s2 | Step 2 | minor | | running | b | |\n'
  } > "$1/plan/current-initiative/initiative.md"
}

# archive_log <root> <n> <feature id>: the build log path in an archive folder of a step worktree.
archive_log() { echo "$1/plan/.initiative-worktrees/step-$2/plan/_archive/$3-2026-12-05/build-log.md"; }

# move_log <from> <to>: moves a build log, as ship does.
move_log() {
  mkdir -p "$(dirname "$2")"
  mv -f "$1" "$2"
}

# --- REQ-002 AC-4: new events after the move -----------------------------
echo ""
echo "=== REQ-002 AC-4: new events print after the log moves to the archive ==="
R="$(make_repo moved)"
write_chart "$R"
add_step "$R" 1
LOG="$(step_log "$R" 1)"
ARCHIVED="$(archive_log "$R" 1 "$FEATURE")"
start_watch "$R" "$WORK/moved.out"

up=no
wait_for has_text "I-C Run: heartbeat: step 1, phase P0" && up=yes
assert_equals "yes" "$up" "REQ-002 AC-4: the watcher prints a first heartbeat for the step"
[ "$up" = yes ] || sed 's/^/        watcher: /' "$OUT_FILE"

BEFORE="I-C Run: event: step 1: P3 Validate: Complete: before ship"
BLOCKED="I-C Run: event: step 1: P4 Ship: Blocked: no remote"
MARKER="I-C Run: event: step 1: P4 Ship: Complete: archive marker"

read_first=no
if [ "$up" = yes ]; then
  insert_above_summary "$LOG" "- P3 Validate: Complete: before ship"
  wait_for has_lines "$BEFORE" && read_first=yes
fi
assert_equals "yes" "$read_first" "REQ-002 AC-4: the watcher reads the current step log before the move"

seen=no
if [ "$read_first" = yes ]; then
  move_log "$LOG" "$ARCHIVED"
  append_line "$ARCHIVED" "- P4 Ship: Blocked: no remote"
  wait_for has_lines "$BLOCKED" && seen=yes
fi
assert_equals "yes" "$seen" "REQ-002 AC-4: the stop added to the archived log prints"

marked=no
if [ "$seen" = yes ]; then
  append_line "$ARCHIVED" "- P4 Ship: Complete: archive marker"
  wait_for has_lines "$MARKER" && marked=yes
fi
assert_equals "yes" "$marked" "REQ-002 AC-4: a later pass prints the archive marker"
stop_watch

assert_equals "1" "$(count_line "$BLOCKED")" "REQ-002 AC-4: the stop prints once"
assert_equals "1" "$(count_matching_events "Blocked: no remote")" "REQ-002 AC-4: the stop gets exactly one event line"
assert_equals "1" "$(count_line "$BEFORE")" "REQ-002 AC-4: the event read before the move does not print again"
assert_equals "0" "$(count_matching_events "old brief")" "REQ-002 AC-4: no older event prints"
assert_equals "3" "$(count_events)" "REQ-002 AC-4: the earlier event, the stop, the marker, and no other event"
assert_equals "0" "$(count_unclocked)" "REQ-002 AC-4: every printed line starts with hh:mm"

# --- REQ-002 AC-5: another feature's archive -----------------------------
echo ""
echo "=== REQ-002 AC-5: an archive of another feature gives no build log ==="
R="$(make_repo other)"
write_chart "$R"
add_step "$R" 1
add_step "$R" 2
rm -f "$(step_log "$R" 1)"
OTHER="$(archive_log "$R" 1 "0000999-old")"
mkdir -p "$(dirname "$OTHER")"
write_log "$OTHER" "another feature"
start_watch "$R" "$WORK/other.out"

# Heartbeats print in step order, so the step 2 heartbeat follows the step 1 heartbeat.
up=no
wait_for has_text "I-C Run: heartbeat: step 2, phase P0" && up=yes
assert_equals "yes" "$up" "REQ-002 AC-5: the watcher prints a first heartbeat for both steps"
[ "$up" = yes ] || sed 's/^/        watcher: /' "$OUT_FILE"
assert_equals "1" "$(count_line "I-C Run: heartbeat: step 1: no build log yet, lock held, merged 0 of 2")" \
  "REQ-002 AC-5: the step 1 heartbeat reads no build log yet"

# Two markers in turn. The pass that prints the second one started step 1 after the append.
FIRST="I-C Run: event: step 2: P1 Plan: Complete: first other marker"
SECOND="I-C Run: event: step 2: P2 Implement: Complete: second other marker"
marked=no
if [ "$up" = yes ]; then
  append_line "$OTHER" "- P4 Ship: Blocked: stop of another feature"
  insert_above_summary "$(step_log "$R" 2)" "- P1 Plan: Complete: first other marker"
  if wait_for has_lines "$FIRST"; then
    insert_above_summary "$(step_log "$R" 2)" "- P2 Implement: Complete: second other marker"
    wait_for has_lines "$SECOND" && marked=yes
  fi
fi
assert_equals "yes" "$marked" "REQ-002 AC-5: later passes print the step 2 markers"
stop_watch

assert_equals "0" "$(count_matching_events "step 1:")" "REQ-002 AC-5: step 1 prints no event from the other archive"
assert_equals "0" "$(count_matching_events "another feature")" "REQ-002 AC-5: no line of the other feature prints"
assert_equals "2" "$(count_events)" "REQ-002 AC-5: the two markers and no other event"
assert_equals "0" "$(count_unclocked)" "REQ-002 AC-5: every printed line starts with hh:mm"

# --- REQ-002 AC-6: a restored log ----------------------------------------
echo ""
echo "=== REQ-002 AC-6: a log restored from the archive repeats nothing ==="
R="$(make_repo restored)"
write_chart "$R"
add_step "$R" 1
LOG="$(step_log "$R" 1)"
ARCHIVED="$(archive_log "$R" 1 "$FEATURE")"
start_watch "$R" "$WORK/restored.out"

up=no
wait_for has_text "I-C Run: heartbeat: step 1, phase P0" && up=yes
assert_equals "yes" "$up" "REQ-002 AC-6: the watcher prints a first heartbeat for the step"
[ "$up" = yes ] || sed 's/^/        watcher: /' "$OUT_FILE"

BEFORE="I-C Run: event: step 1: P3 Validate: Complete: restore before ship"
BLOCKED="I-C Run: event: step 1: P4 Ship: Blocked: restore no remote"
MARKER="I-C Run: event: step 1: P4 Ship: Complete: restore marker"

read_first=no
if [ "$up" = yes ]; then
  insert_above_summary "$LOG" "- P3 Validate: Complete: restore before ship"
  wait_for has_lines "$BEFORE" && read_first=yes
fi
assert_equals "yes" "$read_first" "REQ-002 AC-6: the watcher reads the current step log before the move"

read_archive=no
if [ "$read_first" = yes ]; then
  move_log "$LOG" "$ARCHIVED"
  append_line "$ARCHIVED" "- P4 Ship: Blocked: restore no remote"
  wait_for has_lines "$BLOCKED" && read_archive=yes
fi
assert_equals "yes" "$read_archive" "REQ-002 AC-6: the watcher reads the archived log before the restore"

marked=no
if [ "$read_first" = yes ]; then
  [ ! -f "$ARCHIVED" ] || move_log "$ARCHIVED" "$LOG"
  append_line "$LOG" "- P4 Ship: Complete: restore marker"
  wait_for has_lines "$MARKER" && marked=yes
fi
assert_equals "yes" "$marked" "REQ-002 AC-6: a later pass prints the restore marker"
stop_watch

assert_equals "1" "$(count_line "$BEFORE")" "REQ-002 AC-6: the event read before the move does not print again"
assert_equals "1" "$(count_line "$BLOCKED")" "REQ-002 AC-6: the archived stop does not print again"
assert_equals "0" "$(count_matching_events "old brief")" "REQ-002 AC-6: no older event prints"
assert_equals "3" "$(count_events)" "REQ-002 AC-6: the earlier event, the stop, the marker, and no other event"
assert_equals "0" "$(count_unclocked)" "REQ-002 AC-6: every printed line starts with hh:mm"

# --- REQ-002 AC-4: a symlinked archive folder ----------------------------
echo ""
echo "=== REQ-002 AC-4: a symlinked archive folder in a step worktree ==="
R="$(make_repo linked)"
write_chart "$R"
add_step "$R" 1
rm -f "$(step_log "$R" 1)"
mkdir -p "$WORK/outside" "$R/plan/.initiative-worktrees/step-1/plan/_archive"
write_log "$WORK/outside/build-log.md" "outside"
ln -s "$WORK/outside" "$(dirname "$(archive_log "$R" 1 "$FEATURE")")"
LINK_OUT="$(node "$WATCH" --root "$R" --once 2>&1)"
LINK_CODE=$?

assert_equals "1" "$LINK_CODE" "REQ-002 AC-4: the watcher exits 1 on a symlinked archive folder"
assert_contains "I-C Run: Blocked: refused a symlinked plan path" "$LINK_OUT" \
  "REQ-002 AC-4: the watcher names the refused symlink"
assert_not_contains "heartbeat: step 1, phase" "$LINK_OUT" "REQ-002 AC-4: the watcher reads nothing through the symlink"

print_summary
