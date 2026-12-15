#!/usr/bin/env bash
# Tests for feature 0000886-guard-advice-and-hook-false-positives, REQ-001, REQ-003, REQ-004:
# the shell guard advice names what a script may hold, the dispatch standard names the
# scratch repo helper, and start action 4 puts the baseline output in a temp folder.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
DISPATCH="$ZERO_DIR/standards/agent-dispatch-standards.md"
ROADMAP="$ZERO_DIR/standards/roadmap-standards.md"

echo ""
echo "=== REQ-001 AC-1: the old advice is gone ==="
assert_not_contains "Put such a command in a script instead" "$(rule_text rm-shell-guards "$ROADMAP")" \
  "REQ-001 AC-1: the rule drops the script advice"

echo ""
echo "=== REQ-001 AC-2 and AC-3: the new limit appears and the old strictness stays ==="
assert_rule rm-shell-guards "never runs an action that a guard blocks" "status read" "report build" "suite run"
assert_rule rm-shell-guards '`merge-guard`' '`block-forced-add`' "Never ask to widen them."

echo ""
echo "=== REQ-003 AC-1 to AC-3: the dispatch standard names the helper ==="
assert_rule dispatch-scratch-repo-helper "ravintio-zero/tests/helpers/scratch-repo.sh" "guard stays as it is"
assert_equals "2" "$(grep -E '^[[:space:]]*prompt: "Requirement:' "$DISPATCH" | grep -c 'scratch-repo.sh')" \
  "REQ-003 AC-2: both skeleton prompts name the helper"

echo ""
echo "=== REQ-004 AC-1 and AC-2: start action 4 puts the output in a temp folder ==="
assert_rule p0-start-baseline '`mktemp -d`' '`$TMPDIR`' '`gate-write`' "before the design exists"

print_summary
