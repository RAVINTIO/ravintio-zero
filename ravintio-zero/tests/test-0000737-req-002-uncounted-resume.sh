#!/usr/bin/env bash
# Tests for feature 0000737-driver-live-stops-and-resumes, req-002: uncounted resume (ADR 0389).
#
# A stub claude on PATH stands in for the model. It prints a session id, adds lines to the step
# build log, and ends its turn without merging. The build log ends with a "---" divider and a
# "## Summary" table, as a real one does, so the stub inserts its lines above the divider. The
# suite covers the serial driver and the concurrent driver. Nothing reaches the network.
# 0000840 (ADR 0395): an uncounted resume needs a stop record that held a stop at the session start.
# The cases that expect one seed a record. One record earns one uncounted resume.
# REGRESSION-CANDIDATE: covers the resume cap after a resolved block, tagged for human review

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

# A step session exports these. The fixtures must not see the real initiative.
unset RAVINTIO_INITIATIVE_STEP RAVINTIO_INITIATIVE_ROOT RAVINTIO_INITIATIVE_CONTROL \
  RAVINTIO_INITIATIVE_QUEUE RAVINTIO_INITIATIVE_MODEL RAVINTIO_INITIATIVE_MAX_TURNS CLAUDE_BIN \
  RAVINTIO_STEP_SANDBOX

DRIVER="$SCRIPT_DIR/../scripts/initiative-run.mjs"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/t737r2.XXXXXX")"
require_workspace "$WORK"
WORK="$(cd "$WORK" && pwd -P)"
trap 'rm -rf "$WORK"' EXIT
export GIT_CEILING_DIRECTORIES="$WORK"
export RAVINTIO_GH_BIN=false
source "$SCRIPT_DIR/helpers/scheduler-fixture.sh"

# Write the scheduler fixture stubs first, then replace its stub claude with the one below. The
# fixture keeps an executable stub claude, so make_repo leaves this one in place.
mkdir -p "$WORK/bin"
_write_stubs
cat > "$WORK/bin/claude" <<'STUB'
#!/usr/bin/env bash
# Stub claude. It never merges and never writes ready. k is the session number.
#   twice    sessions 1 and 2 add a Blocked: line, then a Resolved: line
#   work     session 1 adds a Resolved: line, then one more line
#   always   every session adds the same Resolved: line
#   idle     adds nothing
#   archive  session 1 archives the build log, then adds a Resolved: line to the archived copy
#   create   session 1 creates a build log that ends on a Resolved: line
#   unlink   session 1 replaces a symlinked build log with a file that ends on a Resolved: line
#   block    session 1 adds a Resolved: line, then a Blocked: line
d="$STUB_DIR"
printf '%s\n' "$*" >> "$d/claude.log"
k="$(wc -l < "$d/claude.log" | tr -d ' ')"
printf '{"type":"system","subtype":"init","session_id":"sess-abc12345"}\n'
log=plan/current/build-log.md

# Inserts a line above the divider that precedes the Summary heading.
add() {
  node -e '
    const fs = require("fs");
    const [file, line] = process.argv.slice(1);
    const lines = fs.readFileSync(file, "utf8").split("\n");
    lines.splice(lines.indexOf("---", 4), 0, line);
    fs.writeFileSync(file, lines.join("\n"));
  ' "$log" "$1"
}

case "${STUB_MODE:-idle}" in
  twice)
    if [ "$k" -le 2 ]; then
      add "- Blocked: question $k"
      add "- Resolved: answer $k"
    fi
    ;;
  work)
    if [ "$k" = 1 ]; then
      add "- Resolved: the human answered"
      add "- Finding: more work followed"
    fi
    ;;
  always) add "- Resolved: the human answered" ;;
  archive)
    if [ "$k" = 1 ]; then
      mkdir -p "plan/_archive/$STUB_FEATURE-2026-12-05"
      mv "$log" "plan/_archive/$STUB_FEATURE-2026-12-05/build-log.md"
      log="plan/_archive/$STUB_FEATURE-2026-12-05/build-log.md"
      add "- Resolved: the human answered"
    fi
    ;;
  create)
    mkdir -p plan/current
    [ "$k" = 1 ] && printf -- '- Resolved: the human answered\n' > "$log"
    ;;
  unlink)
    if [ "$k" = 1 ]; then
      rm "$log"
      printf -- '- Resolved: the human answered\n' > "$log"
    fi
    ;;
  block)
    if [ "$k" = 1 ]; then
      add "- Resolved: the human answered"
      add "- Blocked: a new question"
    fi
    ;;
  idle) ;;
esac
# A stub that never stops would loop for ever against a driver with no limit.
[ "$k" -lt 20 ] || exit 9
exit 0
STUB
chmod +x "$WORK/bin/claude"

# seed_log <file>. Writes a build log that ends with a divider and a Summary table.
seed_log() {
  cat > "$1" <<'EOF2'
---
title: "Build Log - demo"
---
# Build Log - demo

## Phase Log

- In progress: req-001

---

## Summary

| Field | Value |
|-------|-------|
| Phases | `1` |
EOF2
}

# Prints the root of a serial fixture: two steps, no git repository.
make_serial() {
  local d="$WORK/$1/root"
  mkdir -p "$WORK/$1/stub" "$d/plan/current-initiative" "$d/plan/current"
  cat > "$d/plan/current-initiative/initiative.md" <<EOF2
---
title: "Initiative: demo"
summary: "Two steps."
status: active
---
# Initiative: demo

goal: demo
branch: initiative/0000050-demo
status: active
position: 1

| Step | Feature id | Backlog entries | Bump | Version | Status |
|------|------------|-----------------|------|---------|--------|
| 1 | 0000051-a | 0000011 | minor | | pending |
| 2 | 0000052-b | 0000012 | minor | | pending |
EOF2
  seed_log "$d/plan/current/build-log.md"
  printf '%s' "$d"
}

# Prints the root of a concurrent fixture: one step, with the seeded log on the initiative branch.
make_concurrent() {
  local r
  r="$(make_repo "$1" 1 '1||')"
  seed_log "$r/plan/current/build-log.md"
  git -C "$r" commit -q -am "seed the build log"
  git -C "$r" push -q origin "$BRANCH_NAME"
  git -C "$r" fetch -q origin
  printf '%s' "$r"
}

# run_serial <root> <mode>. Sets OUT and CODE.
run_serial() {
  OUT="$(cd "$1" && PATH="$WORK/bin:$PATH" RAVINTIO_TEMP_PATH_LIMIT=4096 STUB_FEATURE=0000051-a \
    STUB_DIR="$(dirname "$1")/stub" STUB_MODE="$2" node "$DRIVER" --root "$1" 2>&1)"
  CODE=$?
}

# run_concurrent <root> <mode>. Sets OUT and CODE.
run_concurrent() { STUB_FEATURE=0000051-s1 STUB_MODE="$2" run_sched "$1"; }

# seed_record <root>. Writes a stop record that held a stop before the first session.
seed_record() {
  local feature=0000051-a
  [ "$path" = concurrent ] && feature=0000051-s1
  mkdir -p "$1/plan/.initiative-logs"
  chmod 700 "$1/plan/.initiative-logs"
  printf '{"featureId":"%s","line":"- Blocked: an earlier question","resolved":0}\n' "$feature" > "$1/plan/.initiative-logs/step-1.stop.json"
  chmod 600 "$1/plan/.initiative-logs/step-1.stop.json"
}

sessions() { wc -l < "$(dirname "$1")/stub/claude.log" | tr -d ' '; }
resumed() { grep -c -- '--resume sess-abc12345 ' "$(dirname "$1")/stub/claude.log"; }
uncounted_lines() { printf '%s\n' "$OUT" | grep -c 'this resume is not counted'; }
counted_lines() { printf '%s\n' "$OUT" | grep -c 'Resuming: step 1 .*, resume [0-9] of 2'; }
free_line() { printf 'I-C Run: Resuming: step 1 ended its turn on a Resolved: line, this resume is not counted (%s of 5)' "$1"; }

# Asserts the session count, the resume calls, and both kinds of driver line.
# check <label> <root> <sessions> <uncounted> <counted>
check() {
  assert_equals "1" "$CODE" "$1: driver exits 1"
  assert_equals "$3" "$(sessions "$2")" "$1: runs $3 sessions"
  assert_equals "$(($3 - 1))" "$(resumed "$2")" "$1: every later session passes --resume with the session id"
  assert_equals "$4" "$(uncounted_lines)" "$1: prints $4 uncounted resume lines"
  assert_equals "$5" "$(counted_lines)" "$1: prints $5 counted resume lines"
}

for path in serial concurrent; do
  if [ "$path" = serial ]; then
    TAIL="unmerged"
    STOP="I-C Run: Blocked: step 1 exited without merging after 2 resumes"
  else
    TAIL="before ready"
    STOP="I-C Run: Blocked: step 1 exited without reaching ready after 2 resumes"
  fi

  echo ""
  echo "=== req-002 AC-1: a record earns the first resume after a resolved block ($path) ==="
  R="$("make_$path" "$path-1")"
  seed_record "$R"
  "run_$path" "$R" twice
  check "AC-1 ($path)" "$R" 4 1 2
  assert_contains "$(free_line 1)" "$OUT" "AC-1 ($path): prints the uncounted line"
  assert_not_contains "$(free_line 2)" "$OUT" "AC-1 ($path): the second resolved block has no record, so it counts"
  assert_contains "I-C Run: Resuming: step 1 ended its turn $TAIL, resume 1 of 2" "$OUT" "AC-1 ($path): gives resume 1 of 2"
  assert_contains "I-C Run: Resuming: step 1 ended its turn $TAIL, resume 2 of 2" "$OUT" "AC-1 ($path): gives resume 2 of 2"
  assert_contains "$STOP" "$OUT" "AC-1 ($path): stops after the second counted resume"

  echo ""
  echo "=== req-002 AC-2: work after the resolve counts ($path) ==="
  R="$("make_$path" "$path-2")"
  "run_$path" "$R" work
  check "AC-2 ($path)" "$R" 3 0 2
  assert_contains "$STOP" "$OUT" "AC-2 ($path): stops after 2 resumes"

  echo ""
  echo "=== req-002 AC-3: one record earns one uncounted resume ($path) ==="
  R="$("make_$path" "$path-3")"
  seed_record "$R"
  "run_$path" "$R" always
  check "AC-3 ($path)" "$R" 4 1 2
  assert_not_contains "$(free_line 2)" "$OUT" "AC-3 ($path): a second uncounted line needs a second record"
  assert_contains "I-C Run: Resuming: step 1 ended its turn $TAIL, resume 2 of 2" "$OUT" "AC-3 ($path): counts the later resumes"
  assert_contains "$STOP" "$OUT" "AC-3 ($path): stops after 2 counted resumes"

  echo ""
  echo "=== req-002: a Resolved: line that the session did not add counts ($path) ==="
  R="$("make_$path" "$path-4")"
  printf -- '- Resolved: an earlier question\n' > "$R/plan/current/build-log.md"
  if [ "$path" = concurrent ]; then
    git -C "$R" commit -q -am "an earlier resolve"
    git -C "$R" push -q origin "$BRANCH_NAME"
  fi
  "run_$path" "$R" idle
  check "old line ($path)" "$R" 3 0 2

  echo ""
  echo "=== req-002: a Resolved: line in the archived log is uncounted ($path) ==="
  R="$("make_$path" "$path-5")"
  seed_record "$R"
  "run_$path" "$R" archive
  check "archive ($path)" "$R" 4 1 2

  echo ""
  echo "=== req-002: a session that creates the build log is uncounted ($path) ==="
  R="$("make_$path" "$path-6")"
  seed_record "$R"
  rm "$R/plan/current/build-log.md"
  if [ "$path" = concurrent ]; then
    git -C "$R" commit -q -am "no build log"
    git -C "$R" push -q origin "$BRANCH_NAME"
  fi
  "run_$path" "$R" create
  check "create ($path)" "$R" 4 1 2

  echo ""
  echo "=== req-002: a block still stops before any resume ($path) ==="
  R="$("make_$path" "$path-7")"
  "run_$path" "$R" block
  assert_equals "1" "$(sessions "$R")" "block ($path): no resume"
  assert_contains "I-C Run: Blocked: step 1 stopped. - Blocked: a new question" "$OUT" "block ($path): the stop line repeats the Blocked: line"
done

echo ""
echo "=== req-002: a log the driver cannot read at the start adds nothing ==="
R="$(make_serial serial-8)"
mv "$R/plan/current/build-log.md" "$(dirname "$R")/elsewhere.md"
ln -s "$(dirname "$R")/elsewhere.md" "$R/plan/current/build-log.md"
run_serial "$R" unlink
check "symlink at start" "$R" 3 0 2

echo ""
echo "=== req-002: a log made from the real template keeps the last added line ==="
TEMPLATE="$SCRIPT_DIR/../templates/build-log.template.md"

# insert <from> <to> <p0|summary> <text>. Copies a build log and inserts lines above a divider: the
# first one under the P0 heading, or the last one, which precedes the Summary heading.
insert() {
  node -e '
    const fs = require("fs");
    const [from, to, where, text] = process.argv.slice(1);
    const lines = fs.readFileSync(from, "utf8").split("\n");
    const p0 = lines.indexOf("### P0: Discovery");
    const at = where === "p0" ? lines.indexOf("---", p0) : lines.lastIndexOf("---");
    if (p0 < 0 || at < 0) process.exit(1);
    lines.splice(at, 0, ...text.split("\n"), "");
    fs.writeFileSync(to, lines.join("\n"));
  ' "$@"
}

# resolves <start file or ''> <end file>. Prints the result of endsOnResolve.
resolves() {
  node --input-type=module -e '
    import { readFileSync } from "node:fs";
    import { pathToFileURL } from "node:url";
    const [module, start, end] = process.argv.slice(1);
    const { endsOnResolve } = await import(pathToFileURL(module).href);
    const read = (file) => (file ? readFileSync(file, "utf8") : "");
    console.log(endsOnResolve(read(start), read(end)));
  ' "$SCRIPT_DIR/../scripts/step-stops.mjs" "$@"
}

FIRST="$WORK/flow-a.md"
insert "$TEMPLATE" "$FIRST" p0 '- Blocked: which store
- Resolved: the human answered'
assert_equals "true" "$(resolves '' "$FIRST")" "template: a new log with a Resolved: line in P0 ends on it"

insert "$FIRST" "$WORK/flow-b.md" summary '---

### P1: Plan

| Field | Value |
|-------|-------|
| Model tier | primary |

- Blocked: which table
- Resolved: the human answered'
assert_equals "true" "$(resolves "$FIRST" "$WORK/flow-b.md")" "template: a new phase block with its own divider ends on its Resolved: line"

{ cat "$FIRST"; printf -- '- Resolved: a later answer\n'; } > "$WORK/after-resolve.md"
assert_equals "true" "$(resolves "$FIRST" "$WORK/after-resolve.md")" "template: a Resolved: line after the Summary table counts"
{ cat "$WORK/flow-b.md"; printf -- '- Finding: more work followed\n'; } > "$WORK/after-work.md"
assert_equals "false" "$(resolves "$FIRST" "$WORK/after-work.md")" "template: a work line after the Summary table counts"

echo ""
echo "=== req-002: the driver header states the rule ==="
assert_contains "this resume is not counted" "$(grep '^//' "$DRIVER")" "the header names the uncounted resume line"

print_summary
