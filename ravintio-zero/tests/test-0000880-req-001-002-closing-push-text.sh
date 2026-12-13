#!/usr/bin/env bash
# Tests for feature 0000880 REQ-001 and REQ-002: the closing push text of I-D Advance.
# REQ-001: the step merges the base and rebuilds shared files before the closing push.
# REQ-002: the rules name the conflict exit of pipeline-wait.mjs, and item 7 keeps push nothing.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

echo ""
echo "=== REQ-001 AC-1: the rule names the refresh ==="
assert_rule rm-advance-closing-refresh \
  "git fetch origin" "origin/initiative/{id}-{slug}" "id-collisions.mjs" "backlog-index.mjs" "once"

echo ""
echo "=== REQ-001 AC-2: item 7 keeps push nothing ==="
assert_rule rm-advance-closing-wait "push nothing" "pipeline wait"

echo ""
echo "=== REQ-001 AC-3: the ship step mirrors the rule ==="
assert_rule rm-ship-closing-refresh \
  "git fetch origin" "origin/initiative/{id}-{slug}" "id-collisions.mjs" "backlog-index.mjs"

echo ""
echo "=== REQ-002 AC-1: the pipeline wait rule names the conflict exit ==="
assert_rule rm-advance-pipeline-wait \
  "pipeline-wait: conflict" "exit 2" "merge" "push" "again"

echo ""
echo "=== REQ-002 AC-2: item 7 names the conflict exit ==="
assert_rule rm-advance-closing-wait "pipeline-wait: conflict" "push nothing"

print_summary
