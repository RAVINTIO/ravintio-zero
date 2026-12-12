#!/usr/bin/env bash
# Tests for feature 0000840, REQ-005 AC-2: the watcher relays a stop record.
#
# The driver writes plan/.initiative-logs/step-{n}.stop.json with featureId, line, and resolved.
# A running watcher prints one "I-C Run: stop: step {n}: {line}" event for each new or changed
# line and prints it again only when the line changes. The suite waits on watcher output and
# never on a fixed time. A wait ends early when the watcher process exits.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WATCH="$SCRIPT_DIR/../scripts/initiative-watch.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/ravintio-t840-005.XXXXXX")"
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
export RAVINTIO_WATCH_PS="$WORK/no-ps.sh"
printf '#!/usr/bin/env bash\nexit 0\n' > "$RAVINTIO_WATCH_PS"
chmod +x "$RAVINTIO_WATCH_PS"

# make_repo <name>: a chart with step 1 at position 1, a held lock, and a build log.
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
  printf '# Build log\n\n### P0: Discovery\n\n- P0 Discovery: Starting: brief\n' > "$d/plan/current/build-log.md"
  : > "$d/plan/.initiative-runner.lock"
  git -C "$d" init -q
  git -C "$d" add -A
  git -C "$d" commit -q -m "first commit"
  echo "$d"
}

# write_stop <root> <n> <line>: replaces the stop record atomically.
write_stop() {
  node -e 'require("fs").writeFileSync(process.argv[1], JSON.stringify({ featureId: "0000051-s1", line: process.argv[2], resolved: 0 }) + "\n")' "$1/plan/.initiative-logs/step-$2.stop.json.tmp" "$3"
  mv -f "$1/plan/.initiative-logs/step-$2.stop.json.tmp" "$1/plan/.initiative-logs/step-$2.stop.json"
}

start_watch() {
  OUT_FILE="$2"
  : > "$OUT_FILE"
  node "$WATCH" --root "$1" --poll-ms 100 > "$OUT_FILE" 2>&1 &
  WATCH_PID=$!
}

count_text() { grep -cF -- "$1" "$OUT_FILE"; }
has_text() { grep -qF -- "$1" "$OUT_FILE"; }

# wait_for <check> <arg>...: polls until the check passes. It fails after WAIT_SECONDS, or at
# once when the watcher process has exited.
wait_for() {
  local deadline=$((SECONDS + WAIT_SECONDS))
  while :; do
    "$@" && return 0
    if ! kill -0 "$WATCH_PID" 2>/dev/null; then
      "$@"
      return $?
    fi
    [ "$SECONDS" -lt "$deadline" ] || return 1
    sleep 0.1
  done
}

echo ""
echo "=== REQ-005 AC-2: a new stop record prints one stop event ==="
R="$(make_repo relay)"
start_watch "$R" "$WORK/relay.out"
wait_for has_text "heartbeat:"
assert_equals "0" "$?" "the watcher finished its first pass"
write_stop "$R" 1 "Question: which database should the step use?"
wait_for has_text "I-C Run: stop: step 1: Question: which database should the step use?"
assert_equals "0" "$?" "AC-2: prints the stop event"
assert_equals "1" "$(count_text 'I-C Run: stop: step 1: Question: which')" "AC-2: prints it once"

echo ""
echo "=== REQ-005 AC-2: the same line prints no second time ==="
write_stop "$R" 1 "Question: which database should the step use?"
write_stop "$R" 1 "Blocked: the database is missing"
wait_for has_text "I-C Run: stop: step 1: Blocked: the database is missing"
assert_equals "0" "$?" "AC-2: prints a changed line"
assert_equals "1" "$(count_text 'I-C Run: stop: step 1: Question: which')" "AC-2: the first line stays at one print"
assert_equals "1" "$(count_text 'I-C Run: stop: step 1: Blocked:')" "AC-2: the changed line prints once"

echo ""
echo "=== REQ-005 AC-2: a malformed record prints nothing ==="
printf '{not json' > "$R/plan/.initiative-logs/step-1.stop.json.tmp"
mv -f "$R/plan/.initiative-logs/step-1.stop.json.tmp" "$R/plan/.initiative-logs/step-1.stop.json"
write_stop "$R" 2 "Question: step two asks"
wait_for has_text "I-C Run: stop: step 2: Question: step two asks"
assert_equals "0" "$?" "AC-2: a later record still prints"
assert_equals "0" "$(count_text 'not json')" "AC-2: the malformed record prints nothing"
assert_equals "2" "$(count_text 'I-C Run: stop: step 1:')" "AC-2: the malformed record repeats no line"

echo ""
echo "=== REQ-005 AC-2: a symlinked record prints nothing ==="
printf '{"featureId":"x","line":"Question: from a link","resolved":0}\n' > "$WORK/target.json"
ln -s "$WORK/target.json" "$R/plan/.initiative-logs/step-3.stop.json"
write_stop "$R" 4 "Question: step four asks"
wait_for has_text "I-C Run: stop: step 4: Question: step four asks"
assert_equals "0" "$?" "AC-2: a later record still prints"
assert_equals "0" "$(count_text 'from a link')" "AC-2: the symlinked record prints nothing"
stop_watch

echo ""
echo "=== REQ-005 AC-2: a record present at the first pass counts as seen ==="
R="$(make_repo preexisting)"
write_stop "$R" 1 "Question: asked before the watcher started"
start_watch "$R" "$WORK/pre.out"
wait_for has_text "heartbeat:"
write_stop "$R" 2 "Question: marker"
wait_for has_text "I-C Run: stop: step 2: Question: marker"
assert_equals "0" "$(count_text 'asked before the watcher started')" "AC-2: an earlier record prints no event"
stop_watch

print_summary
