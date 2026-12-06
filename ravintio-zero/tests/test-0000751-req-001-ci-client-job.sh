#!/usr/bin/env bash
# Tests for feature 0000751 REQ-001: the eval-langfuse-client CI job installs the locked Langfuse
# packages and runs the real client tests. AC-1: install, then tests. AC-2: no extra rights.
# AC-3 is checked on the pull request itself (ADR-0392).

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WORKFLOW="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null)/.github/workflows/ravintio.yml"

if [ ! -f "$WORKFLOW" ]; then
  echo "  SKIP: no repo workflow next to ravintio-zero/, so this is a consumer copy"
  print_summary
  exit 0
fi

# The job block runs from its key to the next job key or job comment at the same indent.
JOB="$(awk '$0 == "  eval-langfuse-client:" {f=1; print; next} f && /^  [#a-z]/{exit} f{print}' "$WORKFLOW")"
assert_equals "yes" "$([ -n "$JOB" ] && echo yes || echo no)" "AC-1: the eval-langfuse-client job exists"

INSTALL="npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse"
SUITE="bash src/ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh"
line_of() { printf '%s\n' "$JOB" | grep -nF -- "$1" | head -1 | cut -d: -f1; }
INSTALL_AT="$(line_of "run: $INSTALL")"
SUITE_AT="$(line_of "run: $SUITE")"
assert_equals "yes" "$([ -n "$INSTALL_AT" ] && [ -n "$SUITE_AT" ] && [ "$INSTALL_AT" -lt "$SUITE_AT" ] && echo yes || echo no)" "AC-1: the approved npm ci command runs before the client suite"
assert_contains 'RAVINTIO_REQUIRE_LANGFUSE: "1"' "$JOB" "AC-1: the job requires the packages"
assert_contains "EVAL_SCRIPTS: ravintio-zero/scripts" "$JOB" "AC-1: the suite runs beside the installed packages"
assert_equals "1" "$(printf '%s\n' "$JOB" | grep -c 'npm ' || true)" "AC-1: the job runs one npm command"

assert_contains "if: github.event_name == 'pull_request' && github.event.action != 'closed'" "$JOB" "AC-2: the job carries the pull request guard"
assert_contains "contents: read" "$JOB" "AC-2: read-only contents"
assert_not_contains "write" "$JOB" "AC-2: no write right"
assert_not_contains "secrets." "$JOB" "AC-2: no secret"
assert_contains "persist-credentials: false" "$JOB" "AC-2: the checkout keeps no token"
assert_equals "1" "$(printf '%s\n' "$JOB" | grep -c 'uses:' || true)" "AC-2: the job uses one action"
assert_equals "1" "$(printf '%s\n' "$JOB" | grep -cE 'uses: actions/checkout@[0-9a-f]{40}' || true)" "AC-2: that action is a checkout at a commit"

assert_not_contains "eval-run" "$JOB" "AC-2: the job never names the runner (0000642 REQ-002 AC-3)"
assert_not_contains "eval-langfuse" "$(cat "$SCRIPT_DIR/../hooks/ravintio.yml")" "the consumer template gets no install job"

print_summary
