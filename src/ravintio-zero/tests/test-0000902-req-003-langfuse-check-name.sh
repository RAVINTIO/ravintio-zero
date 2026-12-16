#!/usr/bin/env bash
# Tests for feature 0000902 req-003: the workflow declares the check name that a ruleset can require.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WORKFLOW="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel 2>/dev/null)/.github/workflows/ravintio.yml"

if [ ! -f "$WORKFLOW" ]; then
  echo "  SKIP: no repo workflow next to ravintio-zero/, so this is a consumer copy"
  print_summary
  exit 0
fi

JOB="$(awk '$0 == "  eval-langfuse-client:" {f=1; print; next} f && /^  [#a-z]/{exit} f{print}' "$WORKFLOW")"
assert_contains "    name: eval-langfuse-client" "$JOB" "req-003 AC-1: the job declares its check name"
assert_contains "if: github.event_name == 'pull_request' && github.event.action != 'closed'" "$JOB" "req-003 AC-1: the job keeps its guard"

print_summary
