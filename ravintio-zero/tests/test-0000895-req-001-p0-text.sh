#!/usr/bin/env bash
# Tests for feature 0000895, req-001, req-003, and req-004 text:
# the sentinel rule names the run files, the baseline rule names the CI route
# and the Suite run line, and the P3 and ship text name the same line.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

echo ""
echo "=== req-001 AC-1 and AC-2: the sentinel rule names the run files and the Write tool ==="
assert_rule p0-start-sentinel "plan/.feature-id" "plan/.run-mode" "plan/.run-speed"
assert_rule p0-start-sentinel "Write tool" "fails as a whole"

echo ""
echo "=== req-001 AC-3: the sentinel rule keeps its base text ==="
assert_rule p0-start-sentinel "Write the sentinel" "Include in the discovery commit." "call of its own, before any \`plan/\` artifact"

echo ""
echo "=== req-003 AC-1: the Suite run line appears in P0, P3, and ship ==="
assert_rule p0-start-baseline "Suite run: baseline ended"
assert_rule piv-p3-test-step "Suite run: P3 ended"
assert_rule shp-assessment-contents "Suite run:" "baseline" "P3"

echo ""
echo "=== req-004 AC-3: the baseline rule names the CI route and keeps the local run ==="
assert_rule p0-start-baseline "CI log" "baseline-failures.mjs record"
assert_rule p0-start-baseline "baseline-command.mjs" "clean clone" "exits 1" "7200000"

print_summary
