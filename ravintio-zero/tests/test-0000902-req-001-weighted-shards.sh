#!/usr/bin/env bash
# Tests for feature 0000902 req-001: both runners split suites into shards by recorded weight
# (ADR-0413). Each world copies a runner into a temporary tests folder with five passing suites,
# two of them in regression/, and no git repository.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

PWSH="${RAVINTIO_PWSH:-pwsh}"

# world KIND EXT WEIGHTS_FILE: a tests folder for one runner.
world() {
  local t="$WORK/$1" name dir line
  mkdir -p "$t/regression"
  cp "$SCRIPT_DIR/run-tests.$2" "$t/run-tests.$2"
  for name in a b c d e; do
    dir="$t"; case "$name" in d|e) dir="$t/regression" ;; esac
    case "$2" in
      sh) line="echo \"ran $name\"" ;;
      *) line="Write-Host 'ran $name'; exit 0" ;;
    esac
    printf '%s\n' "$line" > "$dir/test-$name.$2"
  done
}

# run KIND EXT SHARD: sets CODE, OUT, and RAN (the sorted suite letters that ran).
run() {
  unset RAVINTIO_TEST_QUIET
  if [ "$2" = sh ]; then
    OUT="$(RAVINTIO_SHARD="$3" RAVINTIO_PWSH=/nonexistent bash "$WORK/$1/run-tests.sh" 2>&1)"
  else
    OUT="$(RAVINTIO_SHARD="$3" "$PWSH" -NoProfile -File "$WORK/$1/run-tests.ps1" 2>&1)"
  fi
  CODE=$?
  RAN="$(printf '%s\n' "$OUT" | tr -d '\r' | sed -n 's/^ran \([a-e]\)$/\1/p' | LC_ALL=C sort | tr -d '\n')"
}

check_runner() {
  local ext="$1" file="$2" kind="w-$1"
  world "$kind" "$ext"
  printf '# weights\ndefault 10\ntest-a.%s 100\ntest-c.%s nonsense\n' "$ext" "$ext" > "$WORK/$kind/$file"
  run "$kind" "$ext" 1/2
  assert_equals "0 a" "$CODE $RAN" "req-001 AC-1: $ext shard 1 holds only the heavy suite ($OUT)"
  run "$kind" "$ext" 2/2
  assert_equals "0 bcde" "$CODE $RAN" "req-001 AC-1 AC-2: $ext shard 2 holds the rest, the bad line included"

  # The heaviest suite goes first, wherever it sits in run order.
  printf 'default 10\ntest-e.%s 100\n' "$ext" > "$WORK/$kind/$file"
  run "$kind" "$ext" 1/2
  assert_equals "e" "$RAN" "req-001 AC-1: $ext places the heaviest suite first"

  rm "$WORK/$kind/$file"
  run "$kind" "$ext" 2/3
  assert_equals "be" "$RAN" "req-001 AC-2: $ext with no weights file runs suite k mod n"
}

check_runner sh shard-weights.tsv
if command -v "$PWSH" >/dev/null 2>&1; then
  check_runner ps1 shard-weights-windows.tsv
else
  echo "  SKIP: pwsh not found"
fi

# A split that fails must fail the run, never pass with no suite.
world w-broken sh
mkdir -p "$WORK/bin"
printf '#!/usr/bin/env bash\nexit 3\n' > "$WORK/bin/awk"
chmod +x "$WORK/bin/awk"
PATH="$WORK/bin:$PATH" run w-broken sh 1/2
assert_equals "2 " "$CODE $RAN" "req-001 AC-2: a failed split exits 2 and runs no suite ($OUT)"

for file in shard-weights.tsv shard-weights-windows.tsv; do
  assert_equals "yes" "$([ -s "$SCRIPT_DIR/$file" ] && echo yes || echo no)" "req-001: $file ships with weights"
done

print_summary
