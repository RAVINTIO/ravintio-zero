#!/usr/bin/env bash
# Tests for feature 0000842-docs-current-guards-cover-writes, req-002 and req-003.
# The dependency graph names each hook file, and the registry and graph manifests carry triggers.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"
GRAPH="$ROOT/docs/dependency-graph.md"
HOOKS="$ROOT/src/ravintio-zero/hooks/enforcement"

echo ""
echo "=== REQ-003 AC-3: the graph names each hook file ==="
for f in "$HOOKS"/*.mjs; do
  name="$(basename "$f" .mjs)"
  assert_contains "$name" "$(cat "$GRAPH")" "graph names $name"
done

echo ""
echo "=== REQ-003 AC-1 and AC-2: the graph manifest has triggers ==="
GRAPH_MANIFEST="$(cat "$ROOT/docs/manifest/dependency-graph.md.yml")"
assert_contains "src/*/component.yml" "$GRAPH_MANIFEST" "graph manifest triggers on component.yml"
assert_contains "src/ravintio-zero/hooks/enforcement/*" "$GRAPH_MANIFEST" "graph manifest triggers on hook files"

echo ""
echo "=== REQ-002 AC-2: the registry manifest has a trigger ==="
assert_contains "src/*/component.yml" "$(cat "$ROOT/docs/manifest/component-registry.md.yml")" "registry manifest triggers on component.yml"

print_summary
