#!/usr/bin/env bash
# Tests for feature 0000744-runner-named-suites.
#
# req-001: run-tests.sh runs the suites named as its arguments with the environment of a full run.
# req-002: each suite has a time limit, and the runner names a suite that passes it.
# req-003: the limit never turns a failed or stopped suite into a pass.
#
# Each case runs the real runner over a small copy of tests/.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# This suite also runs from tests/regression/, so find tests/ either way.
TESTS_DIR="$SCRIPT_DIR"
[ -f "$TESTS_DIR/run-tests.sh" ] || TESTS_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$TESTS_DIR/helpers/assert.sh"

TMP="$(mktemp -d "${TMPDIR:-/tmp}/named-suites.XXXXXX")" || TMP=""
[ -n "$TMP" ] && [ -d "$TMP" ] || { echo "FAIL: mktemp gave no folder"; exit 1; }
ORPHAN_FILE="$TMP/orphan.pid"
cleanup() {
  [ -s "$ORPHAN_FILE" ] && kill "$(cat "$ORPHAN_FILE")" 2>/dev/null
  rm -rf "$TMP"
}
trap cleanup EXIT

# Builds a tests/ folder with the runner and no suite, and prints its path.
make_dir() {
  local d="$TMP/$1/tests"
  mkdir -p "$d/helpers" "$d/regression"
  cp "$TESTS_DIR/run-tests.sh" "$d/"
  cp "$TESTS_DIR/helpers/assert.sh" "$TESTS_DIR/helpers/git-isolation.sh" "$d/helpers/"
  printf '{"tests":[]}\n' > "$d/regression/regression-manifest.json"
  echo "$d"
}

# Writes a bash suite from its body.
suite() { printf '#!/usr/bin/env bash\n%s\n' "$2" > "$1"; }

# Runs a fixture runner in normal mode. Extra NAME=value words come first, then "--", then arguments.
run() {
  local dir="$1" vars=()
  shift
  while [ "$#" -gt 0 ] && [ "$1" != "--" ]; do vars+=("$1"); shift; done
  [ "$#" -gt 0 ] && shift
  OUT="$(env -u RAVINTIO_TEST_QUIET -u RAVINTIO_SHARD -u RAVINTIO_SUITE_TIMEOUT RAVINTIO_PWSH=/nonexistent/pwsh \
    ${vars[@]+"${vars[@]}"} bash "$dir/run-tests.sh" "$@" 2>&1)"
  CODE=$?
}

PROBE='echo "PROBE_$(basename "$0" .sh) limit=${RAVINTIO_TEMP_PATH_LIMIT:-} nosystem=${GIT_CONFIG_NOSYSTEM:-} step=${RAVINTIO_INITIATIVE_STEP:-unset} ceiling=$([ "${GIT_CEILING_DIRECTORIES:-}" = "$TMPDIR" ] && echo tmp) run=$(basename "$TMPDIR" | sed "s/_[^_]*$//")"'
probe_lines() { printf '%s\n' "$OUT" | grep '^PROBE_' | LC_ALL=C sort; }

echo "=== req-001 AC-1: named suites run alone with the full run's environment ==="
D="$(make_dir named)"
suite "$D/test-probe.sh" "$PROBE"
suite "$D/regression/test-probe-reg.sh" "$PROBE"
suite "$D/test-unnamed.sh" 'echo UNNAMED_RAN; exit 1'
run "$D" RAVINTIO_INITIATIVE_STEP=1
FULL="$(probe_lines)"
run "$D" RAVINTIO_INITIATIVE_STEP=1 -- test-probe.sh regression/test-probe-reg.sh
assert_equals "0" "$CODE" "the named run exits 0"
assert_not_contains "UNNAMED_RAN" "$OUT" "an unnamed suite does not run"
assert_contains "Feature suites:    1 passed, 0 failed." "$OUT" "one feature suite counts"
assert_contains "Regression suite:  1 passed, 0 failed." "$OUT" "one regression suite counts"
assert_equals "$FULL" "$(probe_lines)" "the suites see the values of a full run"
assert_contains "limit=4096 nosystem=1 step=unset ceiling=tmp run=ravintio_run" "$(probe_lines)" "the values are the runner's"
run "$D" -- "$D/test-probe.sh" test-probe-reg.sh
assert_equals "0" "$CODE" "a path and a regression-only name work"
assert_contains "Regression suite:  1 passed, 0 failed." "$OUT" "the plain name finds the regression suite"

echo "=== req-001 AC-2: a bad request runs nothing ==="
mkdir -p "$TMP/elsewhere"
suite "$TMP/elsewhere/test-probe.sh" 'echo OUTSIDE_RAN'
for bad in test-nope.sh helpers/assert.sh "$TMP/elsewhere/test-probe.sh" run-tests.sh; do
  run "$D" -- test-probe.sh "$bad"
  assert_equals "2" "$CODE" "exit 2 for $(basename "$bad")"
  assert_contains "No such suite" "$OUT" "the reason names a missing suite for $(basename "$bad")"
  assert_not_contains "PROBE_" "$OUT" "no suite runs for $(basename "$bad")"
done
run "$D" RAVINTIO_SHARD=1/2 -- test-probe.sh
assert_equals "2" "$CODE" "a shard with a suite name exits 2"
assert_contains "RAVINTIO_SHARD" "$OUT" "the reason names the variable"
assert_not_contains "PROBE_" "$OUT" "no suite runs with a shard"

echo "=== req-002 AC-1: a suite past the limit fails with its name ==="
D="$(make_dir slow)"
suite "$D/test-a-slow.sh" 'sleep 60'
suite "$D/test-b-pass.sh" 'echo B_RAN'
for quiet in 0 1; do
  run "$D" RAVINTIO_SUITE_TIMEOUT=2 RAVINTIO_TEST_QUIET=$quiet
  assert_equals "1" "$CODE" "quiet=$quiet: the run exits 1"
  assert_contains "Suite passed its time limit of 2 s: test-a-slow.sh" "$OUT" "quiet=$quiet: the line names the suite"
  assert_contains "$(printf 'Failed suites:\n  test-a-slow.sh')" "$OUT" "quiet=$quiet: the suite counts as failed"
  assert_contains "$(printf 'Timed out suites:\n  test-a-slow.sh')" "$OUT" "quiet=$quiet: the suite is listed as timed out"
  assert_contains "Feature suites:    1 passed, 1 failed." "$OUT" "quiet=$quiet: the next suite runs"
done

echo "=== req-002 AC-2: the child processes stop ==="
D="$(make_dir children)"
CHILD_FILE="$TMP/child.pid"
suite "$D/test-children.sh" "sleep 90 & echo \$! > '$CHILD_FILE'
( sleep 90 & echo \$! > '$ORPHAN_FILE' )
sleep 90"
START=$SECONDS
run "$D" RAVINTIO_SUITE_TIMEOUT=2 RAVINTIO_TEST_QUIET=1
assert_equals "yes" "$([ $((SECONDS - START)) -lt 45 ] && echo yes || echo no)" "the runner does not wait for the orphan"
assert_equals "yes" "$([ -s "$CHILD_FILE" ] && ! kill -0 "$(cat "$CHILD_FILE")" 2>/dev/null && echo yes || echo no)" "the child process no longer runs"

echo "=== req-002 AC-3: a bad limit value stops the run ==="
D="$(make_dir values)"
suite "$D/test-pass.sh" 'echo PASS_RAN'
run "$D"
assert_contains "Time limit: 1800 s for each suite" "$OUT" "an unset value means 1800"
for value in 0 abc -1; do
  run "$D" "RAVINTIO_SUITE_TIMEOUT=$value"
  assert_equals "2" "$CODE" "$value exits 2"
  assert_contains "RAVINTIO_SUITE_TIMEOUT must be" "$OUT" "$value prints the reason"
  assert_not_contains "PASS_RAN" "$OUT" "$value runs no suite"
done

echo "=== req-003 AC-1: a stopped suite that exits 0 still fails ==="
D="$(make_dir trap)"
suite "$D/test-trap.sh" "trap 'exit 0' TERM
sleep 60 & wait"
run "$D" RAVINTIO_SUITE_TIMEOUT=2
assert_equals "1" "$CODE" "the run exits 1"
assert_contains "$(printf 'Timed out suites:\n  test-trap.sh')" "$OUT" "the suite is timed out"
assert_contains "Feature suites:    0 passed, 1 failed." "$OUT" "the suite is failed"

echo "=== req-003 AC-2: other failures are not timeouts ==="
D="$(make_dir codes)"
suite "$D/test-exit-124.sh" 'exit 124'
suite "$D/test-exit-2.sh" 'exit 2'
suite "$D/test-signal.sh" 'kill -TERM $$; sleep 5'
run "$D"
assert_equals "1" "$CODE" "the run exits 1"
assert_contains "Feature suites:    0 passed, 3 failed." "$OUT" "all three fail"
assert_not_contains "Timed out suites:" "$OUT" "none is timed out"
assert_not_contains "PowerShell suites: pwsh" "$OUT" "exit 2 is not a skip"

echo "=== req-003 AC-3: the fallback keeps the exit code ==="
D="$(make_dir noperl)"
suite "$D/test-a-pass.sh" 'exit 0'
suite "$D/test-b-fail.sh" 'exit 124'
run "$D" RAVINTIO_TIMEOUT_NO_PERL=1
assert_equals "1" "$CODE" "the run exits 1"
assert_equals "1" "$(printf '%s\n' "$OUT" | grep -c 'suites run with no time limit')" "one warning"
assert_contains "Feature suites:    1 passed, 1 failed." "$OUT" "one pass and one failure"
assert_not_contains "Timed out suites:" "$OUT" "no timeout without perl"

print_summary
