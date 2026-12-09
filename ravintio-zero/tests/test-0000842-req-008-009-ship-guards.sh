#!/usr/bin/env bash
# Tests for feature 0000842-docs-current-guards-cover-writes, req-008 and req-009.
#
# req-008: archive-check.mjs fails an index that deletes plan/current/ and adds nothing
#          under plan/_archive/, and ship Step 4 stages the archive first and runs it.
# req-009: commit-standards.md and the ship skill state the literal-path rule for git add,
#          and block-forced-add names that rule in its variable messages.
#
# The script tests use a fixture git repo under the step temp folder. No test touches the
# repository that holds the suite.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$SCRIPT_DIR/.."
CHECK="$ZERO_DIR/scripts/archive-check.mjs"
GUARD="$ZERO_DIR/hooks/enforcement/block-forced-add.mjs"

TMP_BASE="${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}"
mkdir -p "$TMP_BASE"
WORK="$(mktemp -d "$TMP_BASE/ship-guards.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

# g <repo> <git args...> runs git in the fixture with a fixed identity.
g() {
  local repo="$1"
  shift
  git -C "$repo" -c user.name=fixture -c user.email=fixture@example.com -c commit.gpgsign=false "$@"
}

# fixture <name> builds a repo with plan/current/design.md and docs/about.md committed.
fixture() {
  local repo="$WORK/$1"
  mkdir -p "$repo/plan/current" "$repo/docs"
  git init -q "$repo"
  printf 'design\n' > "$repo/plan/current/design.md"
  printf 'about\n' > "$repo/docs/about.md"
  g "$repo" add plan/current/design.md docs/about.md
  g "$repo" commit -q -m "chore(fixture): seed"
  printf '%s\n' "$repo"
}

# run_check <repo> [args...] prints the exit code. It leaves stderr in $WORK/err.
run_check() {
  local repo="$1"
  shift
  node "$CHECK" --root "$repo" "$@" 2> "$WORK/err" > "$WORK/out"
  echo $?
}

echo ""
echo "=== req-008 AC-1: a removal with no archive fails ==="
R1="$(fixture r1)"
g "$R1" rm -r -q plan/current
assert_equals "1" "$(run_check "$R1")" "req-008 AC-1: the check exits 1"
assert_contains "plan/_archive" "$(cat "$WORK/err")" "req-008 AC-1: the message names the missing archive"
assert_equals "1" "$(grep -c . "$WORK/err")" "req-008 AC-1: the message is one line"

echo ""
echo "=== req-008 AC-2: a removal with an archive passes ==="
R2="$(fixture r2)"
mkdir -p "$R2/plan/_archive/x"
cp "$R2/plan/current/design.md" "$R2/plan/_archive/x/design.md"
g "$R2" add plan/_archive/x/design.md
g "$R2" rm -r -q plan/current
assert_equals "0" "$(run_check "$R2")" "req-008 AC-2: the check exits 0"

echo ""
echo "=== req-008 AC-3: an index with no removal passes ==="
R3="$(fixture r3)"
printf 'changed\n' >> "$R3/docs/about.md"
g "$R3" add docs/about.md
assert_equals "0" "$(run_check "$R3")" "req-008 AC-3: a change to docs/about.md exits 0"
R3B="$(fixture r3b)"
assert_equals "0" "$(run_check "$R3B")" "req-008 AC-3: an empty index exits 0"
R3C="$(fixture r3c)"
printf 'more\n' >> "$R3C/plan/current/design.md"
g "$R3C" add plan/current/design.md
assert_equals "0" "$(run_check "$R3C")" "req-008 AC-3: a change inside plan/current exits 0"

echo ""
echo "=== req-008: a rename counts as an add plus a delete ==="
R4="$(fixture r4)"
mkdir -p "$R4/plan/_archive/x"
g "$R4" mv plan/current/design.md plan/_archive/x/design.md
assert_equals "0" "$(run_check "$R4")" "req-008: a rename into the archive exits 0"
R5="$(fixture r5)"
g "$R5" mv plan/current/design.md docs/design.md
assert_equals "1" "$(run_check "$R5")" "req-008: a rename out of plan/current to docs exits 1"

echo ""
echo "=== req-008: usage errors exit 2 ==="
assert_equals "2" "$(run_check "$R1" --bogus)" "req-008: an unknown argument exits 2"
assert_equals "2" "$(node "$CHECK" --root 2> /dev/null > /dev/null; echo $?)" "req-008: --root with no folder exits 2"

echo ""
echo "=== req-008: ship Step 4 stages first, then runs the check ==="
assert_rule shp-archive-copy 'git add' 'before' 'git rm -r -q plan/current'
assert_rule shp-archive-check 'node ravintio-zero/scripts/archive-check.mjs' 'Before the commit' 'non-zero exit' 'both run modes'

echo ""
echo "=== req-009 AC-1: the standards name the literal-path rule ==="
assert_rule shp-commit-literal-add-paths 'git add' 'literal path' 'variable' 'glob' 'brace group'
assert_rule shp-literal-add-paths 'git add' 'literal path' 'variable' 'glob' 'brace group'

echo ""
echo "=== req-009 AC-2 and AC-3: the hook messages name the rule ==="
payload() { node -e 'console.log(JSON.stringify({tool_name:"Bash",tool_input:{command:process.argv[1]}}))' "$1"; }
# guard <label> <expected exit> <command> [term]... checks the exit code and each term in the output.
guard() {
  local label="$1" want="$2" cmd="$3" out code term
  shift 3
  out="$(payload "$cmd" | node "$GUARD" 2>&1)"
  code=$?
  assert_equals "$want" "$code" "req-009: $label exits $want"
  for term in "$@"; do
    assert_contains "$term" "$out" "req-009: $label message holds: $term"
  done
}
guard "a variable path" 2 'git add $FILE' "literal-path rule" "block-forced-add"
guard "a variable path in a subshell" 2 '(git add $FILE)' "literal-path rule"
guard "a variable path in a case pattern" 2 'case x in a) git add $FILE;; esac' "literal-path rule"
guard "a variable path with a redirect" 2 'git add $FILE > out.txt' "literal-path rule"
guard "a variable path in a brace group" 2 '{ git add $FILE; }' "literal-path rule"
guard "a command built from a variable" 2 'git${IFS}add x' "literal-path rule"
guard "a variable subcommand" 2 'git $CMD x' "literal-path rule"
guard "a brace expansion" 2 'git add {-f,x}' "brace group"
guard "a forced add" 2 'git add -f plan' ".gitignore"
guard "a literal path" 0 'git add docs/about.md'

print_summary
