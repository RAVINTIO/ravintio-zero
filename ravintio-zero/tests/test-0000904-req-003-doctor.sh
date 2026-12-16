#!/usr/bin/env bash
# Tests for feature 0000904, req-003: the doctor ignores the instruction block that setup adds.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

new_workspace() {
  local ws
  ws=$(mktemp -d "$TMP/ws_XXXXXX")
  cp -r "$ZERO_DIR" "$ws/ravintio-zero"
  mkdir -p "$ws/ravintio-overrides/instructions"
  printf -- '---\ntarget: ravintio-plan\n---\nAlways name the owner.\n' \
    >"$ws/ravintio-overrides/instructions/plan-owner.md"
  git init "$ws" >/dev/null 2>&1
  commit_workspace_pack "$ws"
  printf '%s\n' "$ws"
}

# Runs setup with the given arguments. Output goes to $ws/out, the exit code is returned.
run_setup() {
  local ws="$1"; shift
  (cd "$ws" && GIT_CEILING_DIRECTORIES="$(dirname "$ws")" bash ravintio-zero/setup.sh "$@" >"$ws/out" 2>&1)
}

echo "=== AC-1: doctor passes on a skill that holds an added instruction block ==="
ws=$(new_workspace)
run_setup "$ws" claude-code; rc=$?
assert_equals "0" "$rc" "setup exits 0"
skill="$ws/.claude/skills/ravintio-plan/SKILL.md"
assert_contains "ravintio-overrides:instructions:start" "$(cat "$skill")" "setup added the block"
commit_workspace_pack "$ws"
run_setup "$ws" claude-code --doctor; rc=$?
assert_equals "0" "$rc" "doctor exits 0 with an added block"
cp "$skill" "$TMP/installed-skill.md"

echo "=== AC-2: doctor names a skill with an edit outside the block ==="
{ echo "edited line"; cat "$TMP/installed-skill.md"; } >"$skill"
run_setup "$ws" claude-code --doctor; rc=$?
assert_equals "1" "$rc" "doctor exits 1 on an edit before the block"
assert_contains "skill ravintio-plan differs" "$(cat "$ws/out")" "doctor names the skill"
{ cat "$TMP/installed-skill.md"; echo "edited line"; } >"$skill"
run_setup "$ws" claude-code --doctor; rc=$?
assert_equals "1" "$rc" "doctor exits 1 on an edit after the block"
{ cat "$TMP/installed-skill.md"; echo; } >"$skill"
run_setup "$ws" claude-code --doctor; rc=$?
assert_equals "1" "$rc" "doctor exits 1 on one added blank line"

echo "=== AC-3: doctor names a skill with a start marker and no end marker ==="
cp "$ws/ravintio-zero/skills/ravintio-plan/SKILL.md" "$skill"
printf '\n<!-- ravintio-overrides:instructions:start -->\n' >>"$skill"
run_setup "$ws" claude-code --doctor; rc=$?
assert_equals "1" "$rc" "doctor exits 1 on an unclosed marker"
assert_contains "skill ravintio-plan differs" "$(cat "$ws/out")" "doctor names the skill"

echo "=== AC-1: doctor passes on a block that setup.ps1 added ==="
if command -v pwsh >/dev/null 2>&1; then
  ws=$(new_workspace)
  (cd "$ws" && GIT_CEILING_DIRECTORIES="$TMP" pwsh -NoProfile -File ravintio-zero/setup.ps1 claude-code >"$ws/out" 2>&1); rc=$?
  assert_equals "0" "$rc" "setup.ps1 exits 0"
  skill="$ws/.claude/skills/ravintio-plan/SKILL.md"
  assert_contains "ravintio-overrides:instructions:start" "$(cat "$skill")" "setup.ps1 added the block"
  commit_workspace_pack "$ws"
  run_setup "$ws" claude-code --doctor; rc=$?
  assert_not_contains "skill ravintio-plan differs" "$(cat "$ws/out")" "doctor accepts the setup.ps1 block"
  # The same block with Windows line ends around it.
  node -e '
    const fs = require("fs"), p = process.argv[1];
    fs.writeFileSync(p, fs.readFileSync(p, "latin1").replace(/(instructions:end -->)\n$/, "$1\r\n"), "latin1");
  ' "$skill"
  run_setup "$ws" claude-code --doctor; rc=$?
  assert_not_contains "skill ravintio-plan differs" "$(cat "$ws/out")" "doctor accepts a CRLF block end"
else
  echo "  skipped: pwsh is not installed"
fi

print_summary
