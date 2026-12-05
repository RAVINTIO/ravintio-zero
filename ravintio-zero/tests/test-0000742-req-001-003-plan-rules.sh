#!/usr/bin/env bash
# Tests for feature 0000742-plan-batch-guard-pin-rules, req-001 to req-003:
# the plan skill merges inline units that share a batch, asks a guard change for
# its bypass forms, and compares a new pin with the server it targets.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
PLAN="$ZERO_DIR/skills/ravintio-plan/SKILL.md"

echo ""
echo "=== REQ-001 AC-1: inline units that share a batch are one unit ==="
assert_rule plan-inline-batch-one-unit "share a batch" "run inline" "one unit" "check 11" "build-log-check.mjs"

echo ""
echo "=== REQ-001 AC-2: the Pack Index names the reference and its triggers ==="
ROW=$(grep -F 'references/plan-rules.md' "$PLAN" || true)
assert_contains "concurrency plan" "$ROW" "REQ-001 AC-2: the row names the concurrency plan"
assert_contains "guard or hook" "$ROW" "REQ-001 AC-2: the row names a guard or hook change"
assert_contains "dependency pin" "$ROW" "REQ-001 AC-2: the row names a dependency pin"

echo ""
echo "=== REQ-002 AC-1: a guard or hook requirement lists its bypass forms ==="
assert_rule plan-guard-bypass-list "changes a guard or a hook" "## Bypass forms" "one acceptance criterion for each form"
assert_rule plan-guard-bypass-split "three acceptance criteria" "split the requirement"

echo ""
echo "=== REQ-002 AC-2: the template names the separator forms ==="
assert_rule piv-template-bypass-forms "changes a guard or a hook" "Delete" "one acceptance criterion for each form" "Parentheses" '`case` pattern' "Redirect" "Brace group"
assert_rule plan-guard-bypass-separators "parentheses" '`case` patterns' "redirects" "brace groups"

echo ""
echo "=== REQ-003 AC-1: a new or changed dependency gets a Pin line ==="
assert_rule plan-pin-record "new or changed dependency" "latest release" "registry" 'Pin: {name} {pin}, latest {version}, supports server {version}, project installs {version}'

echo ""
echo "=== REQ-003 AC-2: the pin is compared with the installed server ==="
assert_rule plan-pin-server-match "server that the project installs" "change the pin or the server before P2"

echo ""
echo "=== REQ-003 AC-3: a lower pin states its reason and keeps the version policy ==="
assert_rule plan-pin-below-latest "below the latest release" "reason" "_version-policy.md" "older major"

echo ""
echo "=== NFR-002: the two trees match ==="
REPO="$(cd "$SCRIPT_DIR" && git rev-parse --show-toplevel)"
for rel in skills/ravintio-plan/SKILL.md skills/ravintio-plan/references/plan-rules.md templates/requirement.template.md tests/test-0000742-req-001-003-plan-rules.sh; do
  if cmp -s "$REPO/src/ravintio-zero/$rel" "$REPO/ravintio-zero/$rel"; then
    assert_equals "same" "same" "$rel matches in both trees"
  else
    assert_equals "same" "different" "$rel matches in both trees"
  fi
done

print_summary
