#!/usr/bin/env bash
# 0000900 req-001-002-ship-committed-manifests
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

node "$SCRIPT_DIR/test-0000900-req-001-002-ship-committed-manifests.mjs"
assert_exit_zero "$?" "REQ-001 and REQ-002 every ship world passes"
print_summary
