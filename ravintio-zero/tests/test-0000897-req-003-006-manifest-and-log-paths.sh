#!/usr/bin/env bash
# Tests for feature 0000897, req-003 and req-006: P0 lists a bumped component manifest in
# Component Paths, and the iteration log path differs from the PR changelog path.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/manifest-path-XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

echo ""
echo "=== req-003 AC-1: the template and light discovery name the manifest ==="
assert_contains 'component.yml' "$(sed -n '/^## Component Paths/,/^## Scope/p' "$PACK/templates/design.template.md")" "the design template names the manifest"
assert_rule light-manifest-path 'component.yml' 'Component Paths'

echo ""
echo "=== req-003 AC-2: gate-write allows a listed manifest ==="
PROJ="$TMP/proj"
mkdir -p "$PROJ/plan/current" "$PROJ/src/docs"
printf '## Component Paths\n- src/docs/\n- src/component.yml\n\n## Scope\n- In: docs\n' > "$PROJ/plan/current/design.md"
node -e 'process.stdout.write(JSON.stringify({cwd: process.argv[1], tool_input: {file_path: process.argv[1] + "/src/component.yml"}}))' "$PROJ" \
  | env -u RAVINTIO_INITIATIVE_STEP node "$PACK/hooks/enforcement/gate-write.mjs" > "$TMP/out" 2>&1
assert_exit_zero $? "gate-write exits 0"
assert_not_contains '"deny"' "$(cat "$TMP/out")" "gate-write denies nothing"

echo ""
echo "=== req-006 AC-1: the two records have different paths ==="
path_in() { rule_text "$1" | grep -oE 'plan/changelog/[^`]+\.md' | head -1; }
ITER="$(path_in oa-impl-iteration-log)"
SHIP="$(path_in shp-changelog)"
assert_equals "plan/changelog/{feature-id}-{date}-iteration.md" "$ITER" "the implement rule names the iteration log"
assert_equals "yes" "$([ -n "$SHIP" ] && [ "${ITER/\{date\}/D}" != "${SHIP/\{YYYY-MM-DD\}/D}" ] && echo yes || echo no)" "the PR changelog path differs"

echo ""
echo "=== req-006 AC-2: the guide agrees ==="
assert_contains 'plan/changelog/{feature-id}-<YYYY-MM-DD>-iteration.md' "$(cat "$PACK/templates/iteration-log-guide.md")" "the guide names the iteration log"

print_summary
