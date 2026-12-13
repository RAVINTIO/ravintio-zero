#!/usr/bin/env bash
# Tests for feature 0000885-refused-writes-and-strict-mode, req-001 to req-003:
# a dispatching agent reads the open stops first, a refusal covers every route to a
# write, and the plan bypass rule lists the heredoc, tee, and redirect forms.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
DISPATCH="$ZERO_DIR/standards/agent-dispatch-standards.md"
ORCH="$ZERO_DIR/skills/ravintio-orchestrator/SKILL.md"

echo ""
echo "=== REQ-001 AC-1: the dispatch standard holds the open-stop rule ==="
assert_rule ob-dispatch-open-stops "Blocked:" "Resolved:" "starts no subagent" "open stop"

echo ""
echo "=== REQ-001 AC-2: each skeleton prompt names the check ==="
PROMPTS="$(grep -E '^[[:space:]]*prompt: "Requirement:' "$DISPATCH" || true)"
assert_equals "2" "$(printf '%s\n' "$PROMPTS" | grep -c .)" "REQ-001 AC-2: the skeleton holds two prompts"
assert_equals "2" "$(printf '%s\n' "$PROMPTS" | grep -c 'open stop')" "REQ-001 AC-2: both prompts name the open stop"

echo ""
echo "=== REQ-001 AC-3: the orchestrator names the dispatch standard ==="
assert_contains "agent-dispatch-standards.md" "$(grep -A12 '^## Subagent Dispatch' "$ORCH")" \
  "REQ-001 AC-3: Subagent Dispatch names the standard"

echo ""
echo "=== REQ-002 AC-1 and AC-2: a refusal covers every route ==="
assert_rule ob-hook-refusal-all-routes "refusal" "every route" "Write tool" "heredoc" '`tee`' "redirect" '`/tmp`' "no exception"

echo ""
echo "=== REQ-002 AC-3: the rule changes no guard ==="
assert_rule ob-hook-refusal-all-routes "changes no guard"

echo ""
echo "=== REQ-003 AC-1 and AC-2: the bypass rule lists the write routes ==="
assert_rule plan-guard-bypass-separators "parentheses" '`case` patterns' "redirects" "brace groups" "heredoc" '`tee`' "redirect into a temp folder" '`gate-write`'

print_summary
