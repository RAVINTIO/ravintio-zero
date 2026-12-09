#!/usr/bin/env bash
# 0000842 req-002, req-004, req-005: trigger reasons, the paragraph limit, and history words.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO="$(repo_root)"
CHECK="$PACK/scripts/docs-check.mjs"

TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/docs-rules-XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

# Writes an enabled fixture repo and prints its path.
# Arguments: name, doc text, extra limits lines, the update_when text, extra manifest lines.
fixture() {
  local name="$1" text="$2" limits_extra="$3" trigger="$4" extra="${5:-}"
  local root="$TMP/$name"
  mkdir -p "$root/docs/manifest"
  echo '{}' > "$root/docs/manifest/manifest.schema.json"
  printf '# Manifests\n\n- `docs/a.md`\n' > "$root/docs/manifest/README.md"
  printf '%s\n' "$text" > "$root/docs/a.md"
  {
    printf 'doc: docs/a.md\ntype: reference\nscope: This doc covers the fixture.\n'
    printf 'out_of_scope:\n  - "History belongs in plan/."\nsections: []\n'
    printf 'limits:\n  words: 5000\n  list_items: 10\n%s' "$limits_extra"
    printf 'owner: ravintio-ship\n%s\n%s\n' "$trigger" "$extra"
  } > "$root/docs/manifest/a.md.yml"
  echo "$root"
}

run_check() { node "$CHECK" check --root "$1" 2>&1; }

# Prints n words in sentences of ten, so the sentence length rule stays quiet.
words() {
  local n="$1" i w out=""
  for ((i = 0; i < n; i++)); do
    w="word"
    [ $((i % 10)) -eq 0 ] && w="Word"
    if [ $((i % 10)) -eq 9 ] || [ "$i" -eq $((n - 1)) ]; then w="$w."; fi
    out="$out $w"
  done
  echo "${out# }"
}

REASON='no_trigger_reason: "None."'

echo "=== REQ-002 AC-1: an empty trigger list with no reason fails ==="
ROOT="$(fixture empty-no-reason "# A

Text here." "" "update_when: []")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "the check exits 1"
assert_contains "docs/manifest/a.md.yml" "$OUT" "the message names the manifest"
assert_contains "no_trigger_reason" "$OUT" "the message names the missing key"

echo "=== REQ-002 AC-3: a stated reason passes ==="
ROOT="$(fixture empty-reason "# A

Text here." "" "update_when: []" 'no_trigger_reason: "The merge queue writes this file."')"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "0" "$CODE" "the check exits 0"
assert_contains "docs-check: ok" "$OUT" "the check prints ok"

echo "=== REQ-002: a trigger and a reason contradict ==="
ROOT="$(fixture both "# A

Text here." "" 'update_when:
  - "src/**"' 'no_trigger_reason: "The merge queue writes this file."')"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "the check exits 1"
assert_contains "docs/manifest/a.md.yml" "$OUT" "the message names the manifest"

echo "=== REQ-002: a non-empty trigger list with no reason passes ==="
ROOT="$(fixture trigger-only "# A

Text here." "" 'update_when:
  - "src/**"')"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "0" "$CODE" "the check exits 0"

echo "=== REQ-002: an empty reason string fails ==="
ROOT="$(fixture blank-reason "# A

Text here." "" "update_when: []" 'no_trigger_reason: ""')"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "the check exits 1"

echo "=== REQ-002 AC-2: a changed component.yml names the registry ==="
ROOT="$TMP/ship"
mkdir -p "$ROOT/docs/manifest" "$ROOT/src/demo"
echo '{}' > "$ROOT/docs/manifest/manifest.schema.json"
printf '# Manifests\n\n- `docs/component-registry.md`\n' > "$ROOT/docs/manifest/README.md"
printf '# Registry\n\nText here.\n' > "$ROOT/docs/component-registry.md"
cp "$REPO/docs/manifest/component-registry.md.yml" "$ROOT/docs/manifest/component-registry.md.yml"
echo "id: demo" > "$ROOT/src/demo/component.yml"
(
  cd "$ROOT" || exit 1
  git init -q -b main
  git config user.name t
  git config user.email t@example.com
  git add -A
  git commit -qm base
  git checkout -qb feat/x
  echo "id: demo2" > src/demo/component.yml
  git add -A
  git commit -qm work
)
OUT="$(node "$CHECK" ship --base main --root "$ROOT" 2>&1)"; CODE=$?
assert_equals "1" "$CODE" "ship exits 1"
assert_contains "docs/component-registry.md NOT updated" "$OUT" "ship lists the registry as NOT updated"

echo "=== REQ-002: the real manifests carry triggers or reasons ==="
node -e '
  const fs = require("node:fs");
  const [rules, repo] = process.argv.slice(1);
  import(rules).then((r) => {
    const get = (f) => r.parseManifest(fs.readFileSync(`${repo}/docs/manifest/${f}`, "utf8")).value;
    const hit = (m, p) => m.update_when.some((g) => r.globToRegex(g).test(p));
    const reg = get("component-registry.md.yml");
    const graph = get("dependency-graph.md.yml");
    const about = get("about.md.yml");
    const adr = get("adr.yml");
    console.log(`registry ${hit(reg, "src/demo/component.yml")}`);
    console.log(`graph-component ${hit(graph, "src/demo/component.yml")}`);
    console.log(`graph-hook ${hit(graph, "src/ravintio-zero/hooks/enforcement/gate-write.mjs")}`);
    console.log(`about ${about.update_when.length === 0 && /\S/.test(about.no_trigger_reason ?? "")}`);
    console.log(`adr ${adr.update_when.length === 0 && /\S/.test(adr.no_trigger_reason ?? "")}`);
    console.log(`registry-reason ${"no_trigger_reason" in reg}`);
    console.log(`graph-reason ${"no_trigger_reason" in graph}`);
  });
' "$PACK/hooks/enforcement/docs-rules.mjs" "$REPO" > "$TMP/real.txt" 2>&1
REAL="$(cat "$TMP/real.txt")"
assert_contains "registry true" "$REAL" "the registry triggers on component.yml"
assert_contains "graph-component true" "$REAL" "the graph triggers on component.yml"
assert_contains "graph-hook true" "$REAL" "the graph triggers on an enforcement hook"
assert_contains "about true" "$REAL" "about states a reason"
assert_contains "adr true" "$REAL" "adr states a reason"
assert_contains "registry-reason false" "$REAL" "the registry holds no reason"
assert_contains "graph-reason false" "$REAL" "the graph holds no reason"

echo "=== REQ-004 AC-1: a long paragraph fails ==="
ROOT="$(fixture para-long "# A

$(words 130)" "  paragraph_words: 120
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "the check exits 1"
assert_contains "docs/a.md:3 paragraph-too-long" "$OUT" "the message names the rule and the line"

echo "=== REQ-004 AC-2: a paragraph at the limit passes ==="
ROOT="$(fixture para-edge "# A

$(words 120)" "  paragraph_words: 120
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "0" "$CODE" "the check exits 0"
assert_not_contains "paragraph-too-long" "$OUT" "no finding at the limit"
ROOT="$(fixture para-edge-one "# A

$(words 121)" "  paragraph_words: 120
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"
assert_contains "paragraph-too-long" "$OUT" "one word over the limit fails"

echo "=== REQ-004 AC-3: a manifest with no limit passes a long paragraph ==="
ROOT="$(fixture para-nolimit "# A

$(words 130)" "" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"
assert_not_contains "paragraph-too-long" "$OUT" "no finding without a limit"

echo "=== REQ-004: a long list item fails and a code span counts as one word ==="
ROOT="$(fixture item-long "# A

- $(words 130)
- Short item." "  paragraph_words: 120
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"
assert_contains "docs/a.md:3 paragraph-too-long" "$OUT" "a long list item fails"
assert_not_contains "docs/a.md:4 paragraph-too-long" "$OUT" "a short item passes"
ROOT="$(fixture span "# A

\`$(words 200)\` ends." "  paragraph_words: 5
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"
assert_not_contains "paragraph-too-long" "$OUT" "a code span counts as one word"

echo "=== REQ-004: the limit must be a positive integer ==="
ROOT="$(fixture para-zero "# A

Text here." "  paragraph_words: 0
" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "a zero limit fails"
assert_contains "invalid-manifest" "$OUT" "the message calls the manifest invalid"

echo "=== REQ-005 AC-1: past-time words fail ==="
ROOT="$(fixture hist "# A

Three suites once failed.

The hook used to block.

The hook was formerly strict.

The hook blocks nothing anymore." "" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "1" "$CODE" "the check exits 1"
assert_contains "docs/a.md:3 change-word" "$OUT" "once fails"
assert_contains "docs/a.md:5 change-word" "$OUT" "used to fails"
assert_contains "docs/a.md:7 change-word" "$OUT" "formerly fails"
assert_contains "docs/a.md:9 change-word" "$OUT" "anymore fails"

echo "=== REQ-005 AC-2: a condition passes ==="
ROOT="$(fixture cond "# A

Once the file exists, the hook passes.

The hook passes once the file exists.

Once it exists, the hook passes.

Run it once per file.

Run it once.

Both commit at once.

The hook runs once for each file." "" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "0" "$CODE" "the check exits 0"
assert_not_contains "change-word" "$OUT" "no change-word finding"

echo "=== REQ-005 AC-3: a code span passes ==="
ROOT="$(fixture span-hist "# A

The flags \`used to\` and \`formerly\` and \`once failed\` are names." "" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"; CODE=$?
assert_equals "0" "$CODE" "the check exits 0"
assert_not_contains "change-word" "$OUT" "no finding in a code span"

echo "=== REQ-005: a fenced block stays exempt and the existing words still fail ==="
ROOT="$(fixture fence "# A

\`\`\`
Three suites once failed.
The hook used to block.
\`\`\`

The hook is new." "" "update_when: []" "$REASON")"
OUT="$(run_check "$ROOT")"
assert_not_contains "docs/a.md:4 change-word" "$OUT" "a fenced block stays exempt"
assert_contains "docs/a.md:8 change-word" "$OUT" "the existing word new still fails"

print_summary
