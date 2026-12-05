#!/usr/bin/env bash
# Test: 0000736 req-001 hook block rule
# AC-1: the orchestrator and the implement skill say what a step does after a hook block.
# AC-2: hook-enforcement.md holds the rule and names the Write tool route.
# AC-3: the orchestrator SKILL.md stays within its byte cap and names a hook block.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILL="$ZERO_DIR/skills/ravintio-orchestrator/SKILL.md"
VERBS="Never reword, split, encode, or reorder a command to get past a hook block"

echo "=== AC-1: both skills hold the rule ==="
for id in stops-hook-block implement-hook-block; do
  assert_rule "$id" "$VERBS" "ravintio-zero/standards/hook-enforcement.md" "sanctioned route" "Blocked:"
done
assert_contains "orchestrator-exception-stops.md" "$(grep -F 'A hook block' "$SKILL")" \
  "AC-1: the Pack Index sends a hook block to the exception stops reference"
assert_contains "no sanctioned route" "$(grep -F '| A hook blocks' "$ZERO_DIR/skills/ravintio-orchestrator/references/orchestrator-exception-stops.md")" \
  "AC-1: the stop table holds a message for a hook block"

echo "=== AC-2: the hook standard holds the rule and the route ==="
assert_rule ob-hook-after-block "$VERBS" "sanctioned route" "Blocked:" "never lifts the block by editing a confirmed design, a hook, or a setting"
assert_rule ob-hook-write-route "words inside file content" "Write tool" "never runs the blocked action"

echo "=== AC-3: the orchestrator SKILL.md cap ==="
BYTES=$(strip_rule_anchors < "$SKILL" | wc -c | tr -d ' ')
assert_equals "yes" "$([ "$BYTES" -le 9000 ] && echo yes || echo no)" "AC-3: orchestrator SKILL.md holds $BYTES bytes (cap 9000)"

print_summary
