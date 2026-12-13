#!/usr/bin/env bash
# Tests for feature 0000877 REQ-001 to REQ-003: ship and implement rule text lives in
# references files, every anchor survives, and the skill total keeps headroom under the cap.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
SHIP_DIR="$ZERO_DIR/skills/ravintio-ship"
IMPL_DIR="$ZERO_DIR/skills/ravintio-implement"

# Every anchor of the two skills at the base commit.
SHIP_ANCHORS="orc-prefix-p4 rm-ship-hard-limit-mode shp-hard-limit-merge shp-changelog shp-build-log-check-run shp-build-log-check-stop shp-archive-adrs docs-ship-check shp-archive-copy shp-archive-git-add shp-literal-add-paths orc-ship-stage-by-path rm-ship-untracked-backlog shp-archive-check shp-assessment-input shp-assessment-contents ship-inherited-failures shp-governance-metrics shp-no-fabrication rm-ship-retro oa-ship-product-version rm-ship-no-tag orc-ship-clear-markers shp-pr-local-git-only orc-ship-pr-gated orc-ship-pr-autonomous shp-pr-title-body shp-pr-attribution-check orc-ship-pr-credential-scan rm-ship-option1-commands rm-ship-option1-capture shp-ci-duration-marker rm-ship-option2 rm-ship-local-tag-command orc-ship-final-gated orc-ship-final-autonomous rm-ship-gate-run-mode shp-main-single-commit shp-main-commit-title shp-main-replacement-pr shp-main-no-force-push shp-main-wait-ci oa-ship-initiative-version rm-ship-initiative-intro rm-ship-initiative-order orc-ship-queue-commit shp-initiative-pr-number rm-ship-initiative-ready rm-ship-initiative-plain-merge rm-ship-initiative-merge-line"
IMPL_ANCHORS="orc-prefix-p2 oa-impl-build-target oa-impl-build-target-rules oa-impl-library-standards ob-implement-resolver piv-implement-impact-suites-first piv-implement-tdd-loop-block piv-implement-model-tiers orc-impl-rework implement-inline-unit implement-docs-red implement-non-inline-subagents implement-unit-check implement-affected-tests implement-full-suite-once implement-tests-run-line piv-implement-improvement-loop rm-impl-schema-changes implement-hook-block implement-test-preflight implement-lint-before-commit docs-impl-manifest oa-impl-iteration-log piv-implement-parallel-batches piv-implement-fast-track orc-impl-no-tree-git oa-impl-commit-cadence"

# Prints the anchors of a list that do not resolve exactly once.
unresolved() {
  local id out=""
  for id in $1; do
    rule_text "$id" >/dev/null 2>&1 || out="${out:+$out }$id"
  done
  echo "$out"
}

# Prints the anchors of a list that sit in the given file.
in_file() {
  local id out=""
  for id in $2; do
    grep -q "<!-- rule: $id -->" "$1" || out="${out:+$out }$id"
  done
  echo "$out"
}

echo ""
echo "=== req-001 AC-1: the moved ship anchors resolve in the reference ==="
SHIP_REF="$SHIP_DIR/references/ship-steps.md"
assert_equals "yes" "$([ -f "$SHIP_REF" ] && echo yes || echo no)" "ship-steps.md exists"
assert_equals "" "$(in_file "$SHIP_REF" "shp-changelog shp-assessment-input shp-pr-title-body shp-main-single-commit rm-ship-initiative-ready")" "the sample anchors sit in ship-steps.md"

echo ""
echo "=== req-001 AC-2: the ship skill points to the reference ==="
SHIP_LINES=$(wc -l < "$SHIP_DIR/SKILL.md" | tr -d ' ')
assert_contains "references/ship-steps.md" "$(cat "$SHIP_DIR/SKILL.md")" "the ship Pack Index names ship-steps.md"
assert_equals "yes" "$([ "$SHIP_LINES" -le 135 ] && echo yes || echo no)" "ship SKILL.md holds $SHIP_LINES lines, at most 135"

echo ""
echo "=== req-001 AC-3: every ship anchor resolves once ==="
assert_equals "" "$(unresolved "$SHIP_ANCHORS")" "no ship anchor is missing or duplicated"

echo ""
echo "=== req-002 AC-1: the moved implement anchors resolve in references ==="
IMPL_DOCS="$IMPL_DIR/references/implement-docs.md"
IMPL_DISPATCH="$IMPL_DIR/references/implement-dispatch.md"
assert_equals "yes" "$([ -f "$IMPL_DOCS" ] && [ -f "$IMPL_DISPATCH" ] && echo yes || echo no)" "both implement reference files exist"
assert_equals "" "$(in_file "$IMPL_DOCS" "docs-impl-manifest oa-impl-iteration-log")" "the docs anchors sit in implement-docs.md"
assert_equals "" "$(in_file "$IMPL_DISPATCH" "piv-implement-parallel-batches piv-implement-fast-track orc-impl-no-tree-git")" "the dispatch anchors sit in implement-dispatch.md"

echo ""
echo "=== req-002 AC-2: the implement skill points to both files ==="
IMPL_LINES=$(wc -l < "$IMPL_DIR/SKILL.md" | tr -d ' ')
IMPL_TEXT="$(cat "$IMPL_DIR/SKILL.md")"
assert_contains "references/implement-docs.md" "$IMPL_TEXT" "the implement Pack Index names implement-docs.md"
assert_contains "references/implement-dispatch.md" "$IMPL_TEXT" "the implement Pack Index names implement-dispatch.md"
assert_equals "yes" "$([ "$IMPL_LINES" -le 140 ] && echo yes || echo no)" "implement SKILL.md holds $IMPL_LINES lines, at most 140"

echo ""
echo "=== req-002 AC-3: every implement anchor resolves once ==="
assert_equals "" "$(unresolved "$IMPL_ANCHORS")" "no implement anchor is missing or duplicated"

echo ""
echo "=== req-003 AC-1: the skill total leaves 120 lines ==="
TOTAL=$(cat "$ZERO_DIR"/skills/*/SKILL.md | wc -l | tr -d ' ')
assert_equals "yes" "$([ "$TOTAL" -le 1600 ] && echo yes || echo no)" "skill total $TOTAL is at most 1600"

echo ""
echo "=== req-003 AC-2: the cap stays at 1720 ==="
assert_contains '-le 1720' "$(cat "$SCRIPT_DIR/test-0000384-skill-text.sh")" "test-0000384 keeps 1720"
assert_contains '-le 1720' "$(cat "$SCRIPT_DIR/test-0000743-req-001-002-p2-checks.sh")" "test-0000743 keeps 1720"

print_summary
