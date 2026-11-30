#!/usr/bin/env bash
# Tests for feature 0000643 REQ-006: the Langfuse install guide, its link, and the standard.
# AC-1: the guide names LANGFUSE_BASEURL and not LANGFUSE_HOST. AC-2: the overview links the guide.
# AC-3: the standard documents the new options.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

STANDARD="${EVAL_STANDARD:-$SCRIPT_DIR/../standards/skill-evaluation-standards.md}"
ROOT="$(repo_root "$SCRIPT_DIR")"

guide="$(cat "$ROOT/docs/langfuse-local-install.md" 2>/dev/null || true)"
assert_contains "LANGFUSE_BASEURL" "$guide" "AC-1: the guide names LANGFUSE_BASEURL"
assert_contains "LANGFUSE_PUBLIC_KEY" "$guide" "AC-1: the guide names the public key variable"
assert_contains "LANGFUSE_SECRET_KEY" "$guide" "AC-1: the guide names the secret key variable"
assert_not_contains "LANGFUSE_HOST" "$guide" "AC-1: the guide never names LANGFUSE_HOST"

overview="$(cat "$ROOT/docs/architecture-overview.md" 2>/dev/null || true)"
assert_contains "langfuse-local-install.md" "$overview" "AC-2: the overview links the guide"

text="$(cat "$STANDARD" 2>/dev/null || true)"
for term in "--langfuse" "--skill" "--model" "--ref" "eval-compare.mjs" "results.json" "LANGFUSE_BASEURL"; do
  assert_contains "$term" "$text" "AC-3: the standard holds $term"
done

print_summary
