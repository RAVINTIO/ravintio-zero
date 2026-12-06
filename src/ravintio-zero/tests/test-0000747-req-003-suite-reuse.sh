#!/usr/bin/env bash
# REGRESSION-CANDIDATE: covers P3 reuse of a suite run only for an unmoved tree, tagged for human review
# Test: 0000747 req-003 suite-reuse
# clean-clone-test.mjs names what it ran. suite-reuse.mjs accepts that output
# only for a finished run of the baseline command on an unmoved tree.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CLONE_SCRIPT="$ZERO_DIR/scripts/clean-clone-test.mjs"
REUSE_SCRIPT="$ZERO_DIR/scripts/suite-reuse.mjs"
BASELINE_SCRIPT="$ZERO_DIR/scripts/baseline-command.mjs"
WORK="$(mktemp -d)"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

# A line that only the saved outputs hold. The check must never print it.
SENTINEL="SENTINEL-OUTPUT-LINE-7f3a"
SEEN=""

OUTS="$WORK/outputs"
BASE="$WORK/base"
mkdir -p "$OUTS" "$BASE/plan/current" "$BASE/sub"
git -C "$BASE" init -q
git -C "$BASE" config user.email t@example.com
git -C "$BASE" config user.name t
git -C "$BASE" config commit.gpgsign false
printf 'baselineCommand: "RAVINTIO_TEST_QUIET=1 bash fake-suite.sh"\n' > "$BASE/product.yml"
printf 'baselineCommand: "false"\n' > "$BASE/sub/product.yml"
cat > "$BASE/fake-suite.sh" <<EOF
echo "$SENTINEL"
if [ -n "\${FAKE_FAIL:-}" ]; then
  echo "Feature suites:    0 passed, 1 failed."
  echo "Failed suites:"
  echo "  test-fake.sh"
  exit 1
fi
echo "Feature suites:    1 passed, 0 failed."
EOF
printf 'one\ntwo\nthree\n' > "$BASE/tracked.txt"
printf 'doomed\n' > "$BASE/doomed.txt"
printf 'log\n' > "$BASE/plan/current/build-log.md"
printf 'notes\nmore notes\n' > "$BASE/plan/current/notes.md"
git -C "$BASE" add -A
git -C "$BASE" commit -q -m init
SHA="$(git -C "$BASE" rev-parse HEAD)"
CMD="$(node "$BASELINE_SCRIPT" --file "$BASE/product.yml")"

# head_line sha argv... prints the head line that the clone run must print.
head_line() {
  node -e 'const [sha, ...argv] = process.argv.slice(1); console.log(`clean-clone-test: head ${sha} command ${JSON.stringify(argv)}`);' -- "$@"
}

printf 'jobs:\n  a:\n    runs-on: solaris-1\n' > "$WORK/gap.yml"

echo "=== AC-1: the clone run names what it tested ==="
(cd "$BASE" && node "$CLONE_SCRIPT" -- sh -c 'echo "suite ran"') > "$OUTS/a.out" 2> "$OUTS/a.err"; RC=$?
assert_equals "0" "$RC" "a passing command returns 0"
assert_equals "$(head_line "$SHA" sh -c 'echo "suite ran"')" "$(sed -n 1p "$OUTS/a.out")" "stdout starts with the head line"
assert_equals "suite ran" "$(sed -n 2p "$OUTS/a.out")" "the head line comes before the command output"
assert_equals "clean-clone-test: exit 0" "$(tail -n 1 "$OUTS/a.err")" "stderr ends with the exit line for code 0"
(cd "$BASE" && node "$CLONE_SCRIPT" -- sh -c 'echo "to stderr" >&2; exit 7') > "$OUTS/b.out" 2> "$OUTS/b.err"; RC=$?
assert_equals "7" "$RC" "a failing command's exit code passes through"
assert_equals "clean-clone-test: exit 7" "$(tail -n 1 "$OUTS/b.err")" "stderr ends with the exit line for a non-zero code"
assert_contains "to stderr" "$(cat "$OUTS/b.err")" "the command's stderr comes through"
(cd "$BASE" && node "$CLONE_SCRIPT" --workflow "$WORK/gap.yml" -- true) > "$OUTS/c.out" 2> "$OUTS/c.err"
assert_contains "OS gap:" "$(sed -n 1p "$OUTS/c.out")" "the OS gap line stays first"
assert_equals "$(head_line "$SHA" true)" "$(sed -n 2p "$OUTS/c.out")" "the head line follows the OS gap line"

(cd "$BASE" && node "$CLONE_SCRIPT" -- sh -c 'kill -TERM $$') > "$OUTS/d.out" 2> "$OUTS/d.err"; RC=$?
assert_equals "1" "$RC" "a command that a signal ends returns 1"
assert_equals "clean-clone-test: exit signal SIGTERM" "$(tail -n 1 "$OUTS/d.err")" "the exit line names the signal"

# check dir args... runs suite-reuse.mjs in dir and sets RC and OUT.
check() {
  local dir="$1"
  shift
  OUT="$(cd "$dir" && node "$REUSE_SCRIPT" "$@" 2> "$WORK/check.err")"; RC=$?
  SEEN="$SEEN$OUT$(cat "$WORK/check.err")"
}

# expect_reuse dir output label
expect_reuse() {
  check "$1" check "$2"
  assert_equals "0 reuse: $SHA" "$RC $OUT" "$3: reuse"
}

# expect_run dir output label. The verdict is one "run: {reason}" line and exit 1.
expect_run() {
  local verdict="other: $OUT"
  check "$1" check "$2"
  case "$OUT" in
    *$'\n'*) verdict="more than one line: $OUT" ;;
    "run: "?*) verdict="run" ;;
    *) verdict="other: $OUT" ;;
  esac
  assert_equals "1 run" "$RC $verdict" "$3: run"
}

echo "=== AC-2: outputs from a real clone run ==="
(cd "$BASE" && node "$CLONE_SCRIPT" -- sh -c "$CMD") > "$OUTS/pass.log" 2>&1
expect_reuse "$BASE" "$OUTS/pass.log" "a passing clone run"
(cd "$BASE" && node "$CLONE_SCRIPT" --workflow "$WORK/gap.yml" -- sh -c "$CMD") > "$OUTS/pass-gap.log" 2>&1
expect_reuse "$BASE" "$OUTS/pass-gap.log" "a clone run with an OS gap line"
(cd "$BASE" && FAKE_FAIL=1 node "$CLONE_SCRIPT" -- sh -c "$CMD") > "$OUTS/fail.log" 2>&1
expect_reuse "$BASE" "$OUTS/fail.log" "a finished run that lists a failed suite"
expect_reuse "$BASE/sub" "$OUTS/pass.log" "run from a subfolder"

echo "=== NFR-001: the check is fast ==="
START="$(node -e 'console.log(Date.now())')"
check "$BASE" check "$OUTS/pass.log"
END="$(node -e 'console.log(Date.now())')"
assert_equals "0 yes" "$RC $([ $((END - START)) -lt 5000 ] && echo yes || echo no)" "one check passes in under 5 seconds"

echo "=== AC-2: a missing or false condition ==="
HEAD_OK="$(head_line "$SHA" sh -c "$CMD")"
TOTALS="Feature suites:    1 passed, 0 failed."
EXIT_OK="clean-clone-test: exit 0"
EXIT_BAD="clean-clone-test: exit 1"
# write_log name line... saves a hand-written output.
write_log() {
  local name="$1"
  shift
  printf '%s\n' "$@" > "$OUTS/$name"
}

write_log good.log "$HEAD_OK" "$SENTINEL" "$TOTALS" "$EXIT_OK"
expect_reuse "$BASE" "$OUTS/good.log" "a hand-written output that meets every condition"
write_log harness.log "$HEAD_OK" "$TOTALS" "$EXIT_OK" "" "[exited with code 0]"
expect_reuse "$BASE" "$OUTS/harness.log" "a host task file that adds its exit trailer"
write_log harness-other.log "$HEAD_OK" "$TOTALS" "$EXIT_OK" "" "[exited with code 1]"
expect_run "$BASE" "$OUTS/harness-other.log" "a host trailer with another code"
write_log harness-twice.log "$HEAD_OK" "$TOTALS" "$EXIT_OK" "" "[exited with code 0]" "[exited with code 0]"
expect_run "$BASE" "$OUTS/harness-twice.log" "two host trailers"
write_log harness-late.log "$HEAD_OK" "$TOTALS" "$EXIT_OK" "$SENTINEL" "[exited with code 0]"
expect_run "$BASE" "$OUTS/harness-late.log" "a line between the exit line and the host trailer"
write_log harness-only.log "$HEAD_OK" "$TOTALS" "" "[exited with code 0]"
expect_run "$BASE" "$OUTS/harness-only.log" "a host trailer with no exit line"
write_log shard.log "$HEAD_OK" "Shard 1 of 50" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/shard.log" "a run of one shard"
write_log killed.log "$HEAD_OK" "$TOTALS" "Failed suites:" "  test-fake.sh" "clean-clone-test: exit 137"
expect_run "$BASE" "$OUTS/killed.log" "an exit code other than 0 or 1"
expect_run "$BASE" "$OUTS/absent.log" "a missing file"
write_log no-head.log "$SENTINEL" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/no-head.log" "no head line"
write_log late-head.log "$SENTINEL" "$HEAD_OK" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/late-head.log" "a head line on line 2 with no OS gap line"
write_log late-gap.log "OS gap: local x, CI y" "$SENTINEL" "$HEAD_OK" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/late-gap.log" "a head line on line 3"
HEAD_OTHER="$(head_line "$SHA" sh -c "echo $SENTINEL")"
write_log other-cmd.log "$HEAD_OTHER" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/other-cmd.log" "a different command"
write_log fake-head.log "$HEAD_OTHER" "$SENTINEL" "$HEAD_OK" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/fake-head.log" "a fake matching head line later in the file"
write_log other-shell.log "$(head_line "$SHA" bash -c "$CMD")" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/other-shell.log" "the baseline command under another shell"
write_log extra-arg.log "$(head_line "$SHA" sh -c "$CMD" extra)" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/extra-arg.log" "an extra argument"
write_log sub-cmd.log "$(head_line "$SHA" sh -c false)" "$TOTALS" "$EXIT_OK"
expect_run "$BASE/sub" "$OUTS/sub-cmd.log" "the command of a subfolder manifest"
write_log bad-json.log "clean-clone-test: head $SHA command [\"sh\"," "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/bad-json.log" "a head line with broken JSON"
write_log no-totals.log "$HEAD_OK" "$SENTINEL" "$EXIT_OK"
expect_run "$BASE" "$OUTS/no-totals.log" "no totals line"
write_log no-exit.log "$HEAD_OK" "$SENTINEL" "$TOTALS"
expect_run "$BASE" "$OUTS/no-exit.log" "no exit line"
write_log no-failed.log "$HEAD_OK" "$SENTINEL" "$TOTALS" "$EXIT_BAD"
expect_run "$BASE" "$OUTS/no-failed.log" "a non-zero exit with no failed suite"
write_log empty-failed.log "$HEAD_OK" "$TOTALS" "Failed suites:" "================================" "$EXIT_BAD"
expect_run "$BASE" "$OUTS/empty-failed.log" "a non-zero exit with an empty failed list"
write_log unknown.log "$(head_line 0123456789012345678901234567890123456789 sh -c "$CMD")" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/unknown.log" "an unknown commit"
node -e 'const fs = require("node:fs"); const [file, head, totals, end] = process.argv.slice(1); fs.writeFileSync(file, `${head}\n${"x".repeat(53 * 1024 * 1024)}\n${totals}\n${end}\n`);' \
  -- "$OUTS/huge.log" "$HEAD_OK" "$TOTALS" "$EXIT_OK"
expect_run "$BASE" "$OUTS/huge.log" "a file over 50 MB"
rm -f "$OUTS/huge.log"

# new_world name copies the base repository and sets W to the copy.
new_world() {
  W="$WORK/world-$1"
  cp -R "$BASE" "$W"
}

commit_all() {
  git -C "$1" add -A
  git -C "$1" commit -q -m change
}

echo "=== AC-2: changes only under plan/current/ ==="
new_world pc-untracked
printf 'new\n' > "$W/plan/current/new.md"
expect_reuse "$W" "$OUTS/pass.log" "an untracked file under plan/current/"
new_world pc-modified
printf 'more\n' >> "$W/plan/current/build-log.md"
expect_reuse "$W" "$OUTS/pass.log" "an uncommitted edit under plan/current/"
new_world pc-moved
git -C "$W" mv plan/current/notes.md plan/current/renamed.md
rm "$W/plan/current/build-log.md"
expect_reuse "$W" "$OUTS/pass.log" "a rename and a delete under plan/current/"
new_world pc-committed
printf 'more\n' >> "$W/plan/current/build-log.md"
printf 'new\n' > "$W/plan/current/new.md"
rm "$W/plan/current/notes.md"
commit_all "$W"
expect_reuse "$W" "$OUTS/pass.log" "committed changes under plan/current/"

echo "=== AC-2: the tree moved outside plan/current/ ==="
new_world modified
printf 'four\n' >> "$W/tracked.txt"
expect_run "$W" "$OUTS/pass.log" "a modified tracked file"
git -C "$W" add tracked.txt
expect_run "$W" "$OUTS/pass.log" "a staged edit"
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a committed edit"
new_world added
printf 'new\n' > "$W/added.txt"
expect_run "$W" "$OUTS/pass.log" "an added untracked file"
expect_run "$W/sub" "$OUTS/pass.log" "an untracked file above the current subfolder"
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a committed new file"
new_world sibling
mkdir -p "$W/plan/current-initiative"
printf 'new\n' > "$W/plan/current-initiative/new.md"
expect_run "$W" "$OUTS/pass.log" "a file in a folder whose name starts like plan/current"
new_world renamed
git -C "$W" mv tracked.txt renamed.txt
expect_run "$W" "$OUTS/pass.log" "a renamed file"
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a committed rename"
new_world deleted
rm "$W/doomed.txt"
expect_run "$W" "$OUTS/pass.log" "a deleted file"
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a committed delete"
new_world moved-out
git -C "$W" mv plan/current/notes.md notes.md
expect_run "$W" "$OUTS/pass.log" "a file moved from plan/current/ to elsewhere"
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a committed move out of plan/current/"
new_world moved-in
git -C "$W" mv doomed.txt plan/current/doomed.txt
commit_all "$W"
expect_run "$W" "$OUTS/pass.log" "a file moved into plan/current/"

new_world head-moved
printf 'four\n' >> "$W/tracked.txt"
commit_all "$W"
printf 'one\ntwo\nthree\n' > "$W/tracked.txt"
git -C "$W" add tracked.txt
expect_run "$W" "$OUTS/pass.log" "HEAD moved while the files match the tested commit"

echo "=== AC-2: bad usage and output hygiene ==="
check "$BASE"
assert_equals "2" "$RC" "no arguments exit 2"
check "$BASE" bogus "$OUTS/pass.log"
assert_equals "2" "$RC" "an unknown mode exits 2"
assert_not_contains "$SENTINEL" "$SEEN" "the check never prints lines from the output file"

echo "=== AC-3: the skills use the check ==="
for TREE in "$(pack_tree_src "$SCRIPT_DIR")" "$(pack_tree_installed "$SCRIPT_DIR")"; do
  echo "--- $TREE ---"
  RULE_PACK_ROOT="$TREE" assert_rule implement-full-suite-once "clean-clone-test.mjs" "sh -c" "Suite output:"
  RULE_PACK_ROOT="$TREE" assert_rule p3-suite-reuse "suite-reuse.mjs check" "Suite output:" "exits 0" "baseline"
  RULE_PACK_ROOT="$TREE" assert_rule p3-clean-clone "sh -c"
done

print_summary
