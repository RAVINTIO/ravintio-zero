#!/usr/bin/env bash
# Tests for feature 0000744-runner-named-suites, req-001 AC-3: the implement skill tells a step
# to run affected suites as arguments of the runner, never in a hand-written loop.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

echo "=== req-001 AC-3: the implement skill names the command ==="
assert_rule implement-affected-tests 'RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh {suite}' 'hand-written loop'

print_summary
