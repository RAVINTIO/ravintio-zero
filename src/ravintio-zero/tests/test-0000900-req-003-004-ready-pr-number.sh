#!/usr/bin/env bash
# 0000900 req-003 and req-004: the Ready check blocks a claim that names a PR number other
# than the one in the ready file.
#
# REGRESSION-CANDIDATE: covers the block of a Ready reply with a wrong PR number

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

HOOK="$SCRIPT_DIR/../hooks/enforcement/check-reply-writing.mjs"
TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT

PROJECT="$TMP/project"
CONTROL="$TMP/control"
mkdir -p "$PROJECT/ravintio-zero/scripts" "$CONTROL"
cp "$SCRIPT_DIR/../scripts/initiative-ready.mjs" "$PROJECT/ravintio-zero/scripts/"
printf '5\n' > "$CONTROL/ready"

# decision reply prints "block" when the hook blocks the stop, and nothing otherwise.
decision() {
  node -e 'console.log(JSON.stringify({ hook_event_name: "Stop", cwd: process.argv[1], last_assistant_message: process.argv[2] }))' "$PROJECT" "$1" |
    env RAVINTIO_INITIATIVE_STEP=1 "RAVINTIO_INITIATIVE_CONTROL=$CONTROL" "CLAUDE_PROJECT_DIR=$PROJECT" node "$HOOK" 2>/dev/null |
    node -e 'let d="";process.stdin.on("data",c=>d+=c).on("end",()=>{try{process.stdout.write(String(JSON.parse(d).decision??""))}catch{}})'
}

blocks() { assert_equals "block" "$(decision "$1")" "$2: $1"; }
passes() { assert_equals "" "$(decision "$1")" "$2: $1"; }

echo "=== REQ-003: the claim names the confirmed PR ==="
blocks "02:30 I-D Advance: Ready: PR #9" "REQ-003 AC-1 a wrong number"
blocks "02:30 I-D Advance: Ready: PR #5, then #9" "REQ-003 AC-2 a second bare number"
blocks "02:30 I-D Advance: Ready: PR #5 and PR 9" "REQ-003 AC-2 a second PR number"
passes "02:30 I-D Advance: Ready: PR #5
The step follows PR #9." "REQ-003 AC-3 a number on a later line"
passes "02:30 I-D Advance: Ready: PR #5" "REQ-003 AC-3 the confirmed number"

echo "=== REQ-004: text forms of the claim ==="
for claim in "I-D Advance: Ready: PR **#9**" "I-D Advance: Ready: PR \`#9\`" "I-D Advance: Ready: PR (#9)" "I-D Advance: Ready: PR {9}" "I-D Advance: Ready: PR [#9]"; do
  blocks "$claim" "REQ-004 AC-1 marks around the number"
done
blocks "i-d  advance : ready: pr9" "REQ-004 AC-2 case and spacing"
for claim in "P4 Ship: I-D Advance: Ready: PR #9" "> I-D Advance: Ready: PR #9" "The step wrote I-D Advance: Ready: PR #9 and stopped."; do
  blocks "$claim" "REQ-004 AC-3 a changed prefix"
done
blocks "I-D Advance: Ready:
PR #9" "REQ-004 AC-3 a number on the next line"

print_summary
