#!/usr/bin/env bash
# Tests for feature 0000896, req-004 and req-005: the docs check and the prose check
# share one sentence-length function and one passive function.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
HOOKS="$PACK/hooks/enforcement"

# Prints "docs prose" as 1 or 0 for whether each check reports the given breach on one doc.
# Arguments: doc text, docs rule name, prose rule name.
both() {
  node --input-type=module -e '
    const [, dir, text, docsRule, proseRule] = process.argv;
    const { checkDocument } = await import(dir + "/docs-rules.mjs");
    const { checkText } = await import(dir + "/prose-rules.mjs");
    const manifest = { type: "reference", sections: [], limits: { words: 5000, list_items: 50 } };
    const d = checkDocument(text, manifest).some((b) => b.rule === docsRule) ? 1 : 0;
    const p = checkText(text).some((b) => b.rule === proseRule) ? 1 : 0;
    console.log(d + " " + p);
  ' -- "$HOOKS" "$1" "$2" "$3" 2>&1 | tail -1
}

# n words ending in a full stop.
words() { node -e 'console.log(Array.from({length: +process.argv[1]}, (_, i) => i === 0 ? "Word" : "word").join(" ") + ".")' "$1"; }

echo ""
echo "=== req-004 AC-1: both checks give the same sentence-length result ==="
for n in 24 25 26; do
  want=0; [ "$n" -gt 25 ] && want=1
  assert_equals "$want $want" "$(both "$(words "$n")" sentence-too-long sentence-length)" "a paragraph of $n words"
done
assert_equals "0 0" "$(both "$(words 21)" sentence-too-long sentence-length)" "a paragraph of 21 words"

echo ""
echo "=== req-004 AC-2: the forms still caught ==="
LONG="$(words 27)"
assert_equals "1 1" "$(both "$(printf 'Start here.\n\n%s' "$(echo "$LONG" | sed 's/^Word/word/')")" sentence-too-long sentence-length)" "a lowercase start"
assert_equals "1 1" "$(both "**$LONG**" sentence-too-long sentence-length)" "bold marks"
assert_equals "1 1" "$(both "1. $LONG" sentence-too-long sentence-length)" "a numbered item"

echo ""
echo "=== req-004 AC-3: the docs check keeps 20 words for an ordered list item ==="
assert_equals "1 0" "$(both "1. $(words 21)" sentence-too-long sentence-length)" "an ordered item of 21 words"

echo ""
echo "=== req-005 AC-1: both checks report each passive form that both read ==="
for s in "The file is written." "The file was not written." "The file is quickly sorted." "The files are shown."; do
  assert_equals "1 1" "$(both "$s" passive-voice passive)" "$s"
done

echo ""
echo "=== req-005 AC-1: the docs check keeps its extra forms, and the prose check keeps its own ==="
for s in "The file has been written." "The file is also written." "The file must be written."; do
  assert_equals "1 0" "$(both "$s" passive-voice passive)" "$s"
done
assert_equals "0 1" "$(both "The file is not quickly written." passive-voice passive)" "two adverbs after the verb"

echo ""
echo "=== req-005 AC-2: the forms still caught ==="
for s in "The file is **written**." "The file   is   written." "The File Is Written."; do
  assert_equals "1 1" "$(both "$s" passive-voice passive)" "$s"
done

echo ""
echo "=== req-005 AC-1: neither check reports an active sentence ==="
assert_equals "0 0" "$(both "The agent writes the file." passive-voice passive)" "an active sentence"

echo ""
echo "=== req-004 and req-005: the docs module imports the shared functions ==="
DOCS_SRC="$(cat "$HOOKS/docs-rules.mjs")"
assert_contains 'from "./prose-rules.mjs"' "$DOCS_SRC" "docs-rules.mjs imports prose-rules.mjs"
assert_not_contains 'const PASSIVE = ' "$DOCS_SRC" "docs-rules.mjs holds no passive pattern"
assert_not_contains 'const sentencesOf = ' "$DOCS_SRC" "docs-rules.mjs holds no sentence splitter"

print_summary
