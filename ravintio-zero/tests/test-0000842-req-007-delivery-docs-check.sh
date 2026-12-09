#!/usr/bin/env bash
# Tests for feature 0000842-docs-current-guards-cover-writes, req-007:
# I-E Delivery runs the docs check on the reshaped branch before the PR,
# and the initiative skill names the same check.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
SKILL="$ZERO_DIR/skills/ravintio-initiative/SKILL.md"

echo ""
echo "=== AC-1: the standards name both commands and the stop ==="
assert_rule rm-delivery-docs-check \
  'node ravintio-zero/scripts/docs-check.mjs check' \
  'node ravintio-zero/scripts/docs-check.mjs ship --base origin/main' \
  'reshaped' 'before the PR' 'Exit 1' 'I-E Delivery: Blocked:' 'NOT updated' 'reruns' 'weakened:' 'PR body'

echo ""
echo "=== AC-2: the initiative skill names both commands before the PR step ==="
assert_rule rm-ini-delivery-docs-check \
  'node ravintio-zero/scripts/docs-check.mjs check' \
  'node ravintio-zero/scripts/docs-check.mjs ship --base origin/main' \
  'before' 'I-E Delivery: Blocked:' 'NOT updated' 'weakened:'
CHECK_LINE="$(grep -n 'rule: rm-ini-delivery-docs-check' "$SKILL" | head -1 | cut -d: -f1)"
FINAL_LINE="$(grep -n 'Give the final report' "$SKILL" | head -1 | cut -d: -f1)"
assert_equals "yes" "$([ -n "$CHECK_LINE" ] && [ -n "$FINAL_LINE" ] && [ "$CHECK_LINE" -le "$FINAL_LINE" ] && echo yes || echo no)" \
  "AC-2: the check rule comes before the final report"

echo ""
echo "=== AC-3: delivery runs the check only if docs/manifest/ exists ==="
assert_rule rm-delivery-docs-check 'If `docs/manifest/` exists'
assert_rule rm-ini-delivery-docs-check 'If `docs/manifest/` exists'

echo ""
echo "=== Size: the initiative skill stays under 120 lines ==="
LINES="$(wc -l < "$SKILL" | tr -d ' ')"
assert_equals "yes" "$([ "$LINES" -lt 120 ] && echo yes || echo no)" "the skill has fewer than 120 lines ($LINES)"

print_summary
