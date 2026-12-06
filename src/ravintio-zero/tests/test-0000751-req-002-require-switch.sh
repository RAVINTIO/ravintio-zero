#!/usr/bin/env bash
# Tests for feature 0000751 REQ-002: a switch makes the client suite fail rather than skip if the
# Langfuse packages are absent. AC-1: with the switch. AC-2: without it.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SUITE="$SCRIPT_DIR/test-0000643-req-007-rejected-upload.sh"

TMP_ROOT="$(mktemp -d)"
[ -n "$TMP_ROOT" ] || { echo "FAIL: mktemp gave no folder"; exit 1; }
trap 'rm -rf "$TMP_ROOT"' EXIT

# A copy of the pack with no package folder, so the result does not depend on whether npm ci has
# run here. The runner reads more than its own folder, so the copy holds the whole pack.
cp -R "$SCRIPT_DIR/.." "$TMP_ROOT/pack"
rm -rf "$TMP_ROOT/pack/scripts/eval-langfuse/node_modules"
RUNNER="$TMP_ROOT/pack/scripts/eval-run.mjs"

OUT="$(RAVINTIO_REQUIRE_LANGFUSE=1 EVAL_RUN="$RUNNER" bash "$SUITE" 2>&1)"
CODE=$?
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "AC-1: the switch fails a missing install"
assert_contains "npm ci" "$OUT" "AC-1: the output names npm ci"
assert_not_contains "SKIP:" "$OUT" "AC-1: nothing is skipped"

OUT="$(env -u RAVINTIO_REQUIRE_LANGFUSE EVAL_RUN="$RUNNER" bash "$SUITE" 2>&1)"
CODE=$?
assert_equals "0" "$CODE" "AC-2: with no switch the suite passes"
assert_contains "SKIP: the real client tests need npm ci" "$OUT" "AC-2: with no switch the suite names the skip"

print_summary
