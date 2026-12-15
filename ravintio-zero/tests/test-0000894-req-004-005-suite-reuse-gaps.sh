#!/usr/bin/env bash
# Tests for feature 0000894 REQ-004 and REQ-005: suite-reuse.mjs reads the final
# summary block only, refuses a runner change, and ignores local git settings.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
REUSE_SCRIPT="$ZERO_DIR/scripts/suite-reuse.mjs"
BASELINE_SCRIPT="$ZERO_DIR/scripts/baseline-command.mjs"
WORK="$(mktemp -d)"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

BASE="$WORK/base"
OUTS="$WORK/outputs"
mkdir -p "$BASE" "$OUTS"
git -C "$BASE" init -q
git -C "$BASE" config user.email t@example.com
git -C "$BASE" config user.name t
git -C "$BASE" config commit.gpgsign false
printf 'baselineCommand: "RAVINTIO_TEST_QUIET=1 bash fake-suite.sh"\n' > "$BASE/product.yml"
printf 'one\n' > "$BASE/tracked.txt"
printf 'x\n' > "$BASE/fake-suite.sh"
git -C "$BASE" add -A
git -C "$BASE" commit -q -m init
SHA="$(git -C "$BASE" rev-parse HEAD)"
CMD="$(node "$BASELINE_SCRIPT" --file "$BASE/product.yml")"
HEAD_OK="$(node -e 'const [sha, ...argv] = process.argv.slice(1); console.log(`clean-clone-test: head ${sha} command ${JSON.stringify(argv)}`);' -- "$SHA" sh -c "$CMD")"

# check output sets RC and OUT.
check() {
  OUT="$(cd "$BASE" && node "$REUSE_SCRIPT" check "$1" 2> "$WORK/check.err")"; RC=$?
}
# write_log name line... saves a hand-written output.
write_log() {
  local name="$1"
  shift
  printf '%s\n' "$@" > "$OUTS/$name"
}
expect_run() {
  check "$OUTS/$1"
  case "$OUT" in
    "run: "?*) assert_equals "1" "$RC" "$2: exit 1 with a run line" ;;
    *) assert_equals "run: ..." "$OUT" "$2: a run line" ;;
  esac
}
expect_reuse() {
  check "$OUTS/$1"
  assert_equals "0 reuse: $SHA" "$RC $OUT" "$2: reuse"
}

PASS_TOTALS="Feature suites:    1 passed, 0 failed."
FAIL_TOTALS="Feature suites:    0 passed, 1 failed."

echo ""
echo "=== req-004 AC-1: an earlier summary is ignored ==="
write_log nested.log "$HEAD_OK" "$FAIL_TOTALS" "Failed suites:" "  test-nested.sh" "$PASS_TOTALS" "clean-clone-test: exit 1"
expect_run nested.log "a failed list before the final summary"
write_log nested-ok.log "$HEAD_OK" "$FAIL_TOTALS" "Failed suites:" "  test-nested.sh" "$FAIL_TOTALS" "Failed suites:" "  test-final.sh" "clean-clone-test: exit 1"
expect_reuse nested-ok.log "a failed list in the final summary"

echo ""
echo "=== req-004 AC-2: a runner change is refused ==="
for LINE in "Changed paths:     1 (named above)" "Changed skills:    1 (named above)" "Undiscovered files: 1 (named above)"; do
  write_log changed.log "$HEAD_OK" "$FAIL_TOTALS" "Failed suites:" "  test-final.sh" "$LINE" "clean-clone-test: exit 1"
  expect_run changed.log "a final summary with: $LINE"
done

echo ""
echo "=== req-004 AC-3: the verdict matches the exit code ==="
write_log verdict-bad.log "$HEAD_OK" "$FAIL_TOTALS" "Failed suites:" "  test-final.sh" "All tests passed." "clean-clone-test: exit 1"
expect_run verdict-bad.log "a pass verdict with exit 1"
write_log verdict-ok.log "$HEAD_OK" "$FAIL_TOTALS" "Failed suites:" "  test-final.sh" "One or more tests failed." "clean-clone-test: exit 1"
expect_reuse verdict-ok.log "a fail verdict with exit 1"

echo ""
echo "=== req-004 AC-3: a totals text with no totals line is refused ==="
printf '%s\n' "$HEAD_OK" > "$OUTS/cr.log"
printf 'x\rFeature suites:    1 passed, 0 failed.\n' >> "$OUTS/cr.log"
printf '%s\n' "Changed skills:    1 (named above)" "clean-clone-test: exit 0" >> "$OUTS/cr.log"
expect_run cr.log "a totals text after a bare carriage return"

echo ""
echo "=== req-005 AC-1: a replace ref cannot hide a change ==="
write_log good.log "$HEAD_OK" "$PASS_TOTALS" "All tests passed." "clean-clone-test: exit 0"
expect_reuse good.log "an unchanged tree"
printf 'two\n' > "$BASE/tracked.txt"
OLD="$(git -C "$BASE" rev-parse HEAD:tracked.txt)"
NEW="$(git -C "$BASE" hash-object -w tracked.txt 2>/dev/null || (cd "$BASE" && git hash-object -w tracked.txt))"
git -C "$BASE" replace "$OLD" "$NEW"
expect_run good.log "a changed file behind a replace ref"
git -C "$BASE" replace -d "$OLD" > /dev/null
git -C "$BASE" checkout -q -- tracked.txt

echo ""
echo "=== req-005 AC-2: core.fsmonitor never runs ==="
MARK="$WORK/fsmonitor-ran"
printf '#!/bin/sh\ntouch "%s"\nprintf "\\0"\n' "$MARK" > "$WORK/fsmonitor.sh"
chmod +x "$WORK/fsmonitor.sh"
git -C "$BASE" config core.fsmonitor "$WORK/fsmonitor.sh"
expect_reuse good.log "an unchanged tree with core.fsmonitor set"
assert_equals "no" "$([ -e "$MARK" ] && echo yes || echo no)" "the fsmonitor hook did not run"
git -C "$BASE" config --unset core.fsmonitor

print_summary
