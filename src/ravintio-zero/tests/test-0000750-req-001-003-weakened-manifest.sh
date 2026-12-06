#!/usr/bin/env bash
# 0000750 req-001-003-weakened-manifest
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

node "$SCRIPT_DIR/test-0000750-req-001-003-weakened-manifest.mjs"
WORLDS_EXIT=$?

echo "=== REQ-003 AC-3: the ship skill copies each weakened line into the PR body ==="
assert_rule docs-ship-check "weakened:" "PR body"

assert_exit_zero "$WORLDS_EXIT" "REQ-001 to REQ-003 every ship world passes"
print_summary
