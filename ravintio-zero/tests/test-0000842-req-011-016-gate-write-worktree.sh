#!/usr/bin/env bash
# 0000842 req-011 to req-016: gate-write keeps a step inside its worktree (ADR-0398)
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
node "$SCRIPT_DIR/test-0000842-req-011-016-gate-write-worktree.mjs"
exit $?
