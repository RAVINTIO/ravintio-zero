#!/usr/bin/env bash
# Tests for feature 0000749-hook-rejects-ready-without-file, REQ-001 to REQ-006: the reply
# writing Stop hook blocks a step session that claims Ready with no confirmed ready file
# (ADR-0390).
#
# Each case sets or unsets RAVINTIO_INITIATIVE_STEP, RAVINTIO_INITIATIVE_CONTROL, and
# CLAUDE_PROJECT_DIR for its own hook call. Each control folder is a fixture, so no case reads
# the control folder of the session that runs the suite.
#
# REGRESSION-CANDIDATE: covers the block of a false Ready reply, tagged for human review

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

HOOK="$SCRIPT_DIR/../hooks/enforcement/check-reply-writing.mjs"
HELPER="$SCRIPT_DIR/../scripts/initiative-ready.mjs"
TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT

# The block reason must never hold this text, because only the reply holds it.
MARKER="quokka-marker-7391"
CONFIRMATION="initiative-ready: ready holds PR #48213"
READY_REPLY="02:30 I-D Advance: Ready: PR #48213 $MARKER"

# new_project dir creates a fixture project with the writing output style and no ready script.
new_project() {
  mkdir -p "$1/.claude/output-styles" "$1/ravintio-zero/scripts"
  : > "$1/.claude/output-styles/ravintio-writing.md"
}

# stub_project dir code creates a fixture project whose ready script holds the given code.
stub_project() {
  new_project "$1"
  printf '%s\n' "$2" > "$1/ravintio-zero/scripts/initiative-ready.mjs"
}

# real_project dir creates a fixture project with a copy of the real ready script.
real_project() {
  new_project "$1"
  cp "$HELPER" "$1/ravintio-zero/scripts/initiative-ready.mjs"
}

PROJECT="$TMP/project"
real_project "$PROJECT"
mkdir -p "$PROJECT/sub/.claude/output-styles"
: > "$PROJECT/sub/.claude/output-styles/ravintio-writing.md"

PLAIN_PROJECT="$TMP/plain-project"
real_project "$PLAIN_PROJECT"
rm -rf "$PLAIN_PROJECT/.claude"

NO_SCRIPT="$TMP/no-script"
new_project "$NO_SCRIPT"

SILENT="$TMP/silent"
stub_project "$SILENT" 'process.exit(0);'

OTHER_LINE="$TMP/other-line"
stub_project "$OTHER_LINE" 'console.log("the ready file looks fine");'

EXIT_ONE="$TMP/exit-one"
stub_project "$EXIT_ONE" "console.log(\"$CONFIRMATION\"); process.exitCode = 1;"

# The stub prints the confirmation line first, so only the signal can fail the check.
SIGNAL="$TMP/signal"
stub_project "$SIGNAL" "import fs from \"node:fs\";
fs.writeSync(1, \"$CONFIRMATION\\n\");
process.kill(process.pid, \"SIGTERM\");
setTimeout(() => {}, 5000);"

NO_FILE="$TMP/control-no-file"
VALID="$TMP/control-valid"
EMPTY="$TMP/control-empty"
MALFORMED="$TMP/control-malformed"
LINKED="$TMP/control-linked"
mkdir -p "$NO_FILE" "$VALID" "$EMPTY" "$MALFORMED" "$LINKED"
printf '48213\n' > "$VALID/ready"
: > "$EMPTY/ready"
printf 'PR 48213\n' > "$MALFORMED/ready"
printf '48213\n' > "$TMP/link-target"
ln -s "$TMP/link-target" "$LINKED/ready"

# Restores the usual case: a step session, no ready file, and the project with the real script.
reset_case() {
  STEP="1"
  CONTROL="$NO_FILE"
  PROJECT_ENV="$PROJECT"
  CWD="$PROJECT"
}

# run_payload json runs the hook on one payload. STEP and PROJECT_ENV take the value "unset".
run_payload() {
  local -a args
  args=(-u RAVINTIO_INITIATIVE_STEP -u RAVINTIO_INITIATIVE_CONTROL -u CLAUDE_PROJECT_DIR)
  [ "$STEP" = "unset" ] || args+=("RAVINTIO_INITIATIVE_STEP=$STEP")
  args+=("RAVINTIO_INITIATIVE_CONTROL=$CONTROL")
  [ "$PROJECT_ENV" = "unset" ] || args+=("CLAUDE_PROJECT_DIR=$PROJECT_ENV")
  OUT="$(printf '%s' "$1" | env "${args[@]}" node "$HOOK" 2>/dev/null)"
  CODE=$?
}

# run_hook reply [stop_hook_active]
run_hook() {
  local payload
  payload="$(node -e 'console.log(JSON.stringify({ hook_event_name: "Stop", cwd: process.argv[1], last_assistant_message: process.argv[2], stop_hook_active: process.argv[3] === "true" }))' "$CWD" "$1" "${2:-false}")"
  run_payload "$payload"
}

# run_transcript reply runs the hook on a payload that holds a transcript path and no reply text.
run_transcript() {
  local payload
  payload="$(node -e '
    const fs = require("node:fs");
    const [cwd, file, reply] = process.argv.slice(1);
    const entry = (role, content) => JSON.stringify({ type: role, message: { role, content } });
    fs.writeFileSync(file, entry("user", "Run the step.") + "\n" + entry("assistant", [{ type: "text", text: reply }]) + "\n");
    console.log(JSON.stringify({ hook_event_name: "Stop", cwd, transcript_path: file }));
  ' "$CWD" "$TMP/transcript.jsonl" "$1")"
  run_payload "$payload"
}

# Prints one field of the JSON on the hook stdout, or nothing.
out_field() {
  printf '%s' "$OUT" | node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{process.stdout.write(String(JSON.parse(d)[process.argv[1]]??""))}catch{}})' "$1"
}

assert_blocked() {
  local reason
  reason="$(out_field reason)"
  assert_equals "0" "$CODE" "$1: the hook exits 0"
  assert_equals "block" "$(out_field decision)" "$1: the hook blocks the stop"
  assert_contains "initiative-ready.mjs" "$reason" "$1: the reason names the helper"
  assert_contains "Blocked:" "$reason" "$1: the reason names the way out"
  assert_not_contains "$MARKER" "$reason" "$1: the reason quotes no reply text"
}

assert_passes() {
  assert_equals "0" "$CODE" "$1: the hook exits 0"
  assert_equals "" "$(out_field decision)" "$1: the hook prints no block decision"
}

echo ""
echo "=== req-001 AC-1: a missing file blocks ==="
reset_case
run_hook "$READY_REPLY"
assert_blocked "req-001 AC-1: no ready file"

echo ""
echo "=== req-001 AC-2: a valid file passes ==="
reset_case
CONTROL="$VALID"
run_hook "$READY_REPLY"
assert_passes "req-001 AC-2: a ready file with a PR number"
run_hook "02:30 I-D Advance: Ready: PR #48213

I fixed the test."
assert_passes "req-001 AC-2: a passing reply with a writing breach"
assert_contains "actor-pronoun" "$OUT" "req-001 AC-2: the writing rules still run on a passing reply"
PROJECT_ENV="unset"
run_hook "$READY_REPLY"
assert_passes "req-001 AC-2: the payload cwd is the fallback project root"
PROJECT_ENV="$PROJECT"
CWD="$PROJECT/sub"
run_hook "$READY_REPLY"
assert_passes "req-001 AC-2: CLAUDE_PROJECT_DIR holds the script and the cwd does not"

echo ""
echo "=== req-001 AC-3: a bad file blocks ==="
reset_case
CONTROL="$EMPTY"
run_hook "$READY_REPLY"
assert_blocked "req-001 AC-3: an empty ready file"
CONTROL="$MALFORMED"
run_hook "$READY_REPLY"
assert_blocked "req-001 AC-3: a malformed ready file"
CONTROL="$LINKED"
run_hook "$READY_REPLY"
assert_blocked "req-001 AC-3: a symlinked ready file"

echo ""
echo "=== req-002 AC-1: a missing script blocks ==="
reset_case
CONTROL="$VALID"
PROJECT_ENV="$NO_SCRIPT"
CWD="$NO_SCRIPT"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-1: no ready script"
CWD="$PROJECT"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-1: CLAUDE_PROJECT_DIR wins over a cwd that holds the script"

echo ""
echo "=== req-002 AC-2: a silent exit 0 blocks ==="
reset_case
CONTROL="$VALID"
PROJECT_ENV="$SILENT"
CWD="$SILENT"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-2: exit 0 with no output"
PROJECT_ENV="$OTHER_LINE"
CWD="$OTHER_LINE"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-2: exit 0 with no confirmation line"
PROJECT_ENV="$EXIT_ONE"
CWD="$EXIT_ONE"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-2: the confirmation line with exit 1"

echo ""
echo "=== req-002 AC-3: a signal blocks ==="
reset_case
CONTROL="$VALID"
PROJECT_ENV="$SIGNAL"
CWD="$SIGNAL"
run_hook "$READY_REPLY"
assert_blocked "req-002 AC-3: a signal ends the check"

echo ""
echo "=== req-003: claim forms with separators ==="
reset_case
run_hook "(I-D Advance: Ready: PR #5)
$MARKER"
assert_blocked "req-003 AC-1: a claim in parentheses"
run_hook "$MARKER
done) I-D Advance: Ready: PR #5"
assert_blocked "req-003 AC-2: a claim behind a case pattern"
run_hook "$MARKER

> I-D Advance: Ready: PR #5"
assert_blocked "req-003 AC-3: a claim behind a quote mark"

echo ""
echo "=== req-004: claim forms with wrapping ==="
reset_case
run_hook "{ I-D Advance: Ready: PR #5; }
$MARKER"
assert_blocked "req-004 AC-1: a claim in braces"
run_hook "**02:30 P4 Ship: I-D Advance: Ready:** PR #5
$MARKER"
assert_blocked "req-004 AC-2: a claim behind marks, a time, and a phase prefix"
run_hook "**02:30 P4 Ship: I-D Advance: Ready:** the pull request is open.
$MARKER"
assert_blocked "req-004 AC-2: a line start claim with no PR number"
run_hook "The step wrote I-D Advance: Ready: PR #5 and then stopped.
$MARKER"
assert_blocked "req-004 AC-3: a claim in a sentence"
for claim in "I-D Advance: **Ready:** PR #5" "**I-D Advance:** Ready: PR #5" "I-D  Advance:  Ready: PR #5" "**I-D** Advance: _Ready_: the pull request is open." "I-D Advance:Ready: PR #5" "I-D Advance : Ready : PR #5" "I-D Advance: READY: PR #5" "**P4 Ship**: I-D Advance: Ready: the pull request is open."; do
  run_hook "$claim
$MARKER"
  assert_blocked "req-004 AC-2: marks or spaces inside the status: $claim"
done

echo ""
echo "=== req-005: no silent skip ==="
reset_case
PROJECT_ENV="$PLAIN_PROJECT"
CWD="$PLAIN_PROJECT"
run_hook "$READY_REPLY"
assert_blocked "req-005 AC-1: no writing output style"
reset_case
FILLER="$(node -e 'process.stdout.write("The step ran one check.\n".repeat(1000))')"
assert_equals "true" "$([ "${#FILLER}" -gt 20000 ] && echo true || echo false)" "req-005 AC-2: the filler passes 20000 characters"
run_hook "$FILLER
$READY_REPLY"
assert_blocked "req-005 AC-2: a claim after 20000 characters"
run_hook "$READY_REPLY" true
assert_blocked "req-005 AC-3: a repeat stop"

echo ""
echo "=== req-006 AC-1: another session passes ==="
reset_case
STEP="unset"
run_hook "$READY_REPLY"
assert_passes "req-006 AC-1: RAVINTIO_INITIATIVE_STEP is unset"
STEP="0"
run_hook "$READY_REPLY"
assert_passes "req-006 AC-1: RAVINTIO_INITIATIVE_STEP is not 1"

echo ""
echo "=== req-006 AC-2: a mention passes ==="
reset_case
run_hook "02:30 I-D Advance: Blocked: no ready file.

The step cannot send I-D Advance: Ready: until the push works."
assert_passes "req-006 AC-2: a Blocked reply that names the status in a sentence"
run_hook "02:30 I-D Advance: Blocked: no ready file.

The step cannot send \`I-D Advance: Ready:\` until the push works."
assert_passes "req-006 AC-2: a Blocked reply that names the status in code"

echo ""
echo "=== req-006 AC-3: the transcript claim blocks ==="
reset_case
run_transcript "$READY_REPLY"
assert_blocked "req-006 AC-3: the claim is only in the transcript"

print_summary
