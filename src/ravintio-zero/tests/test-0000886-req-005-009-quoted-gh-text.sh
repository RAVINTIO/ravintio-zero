#!/usr/bin/env bash
# Tests for feature 0000886-guard-advice-and-hook-false-positives, REQ-005 to REQ-009:
# block-forced-add ignores inert quoted text in a gh pr or gh issue call and keeps
# every other block (ADR-0409).
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
GUARD="$SCRIPT_DIR/../hooks/enforcement/block-forced-add.mjs"

payload() { node -e 'console.log(JSON.stringify({tool_name:"Bash",tool_input:{command:process.argv[1]}}))' "$1"; }
# check <label> <expected exit> <command>
check() {
  local out code
  out=$(payload "$3" | node "$GUARD" 2>&1); code=$?
  assert_equals "$2" "$code" "$1 exits $2"
}

echo "=== REQ-005 AC-1 to AC-3: inert quoted text in a gh pr or gh issue call passes ==="
check "REQ-005 AC-1: gh pr create, double-quoted title" 0 'gh pr create --title "Fix git add $F" --body-file $BODY'
check "REQ-005 AC-2: gh issue create, double-quoted title" 0 'gh issue create --title "Fix git add $F" --body-file $BODY'
check "REQ-005 AC-3: gh pr create, single-quoted title" 0 "gh pr create --title 'Fix git add \$F' --body-file \$BODY"

echo ""
echo "=== REQ-006 AC-1 to AC-3: a quoted substitution stays blocked ==="
check "REQ-006 AC-1: a dollar-paren substitution" 2 'gh pr create --title "x $(git add $F)" --body-file $B'
check "REQ-006 AC-2: a backtick substitution" 2 'gh pr create --title "x `git add $F`" --body-file $B'
check "REQ-006 AC-3: a forced add after the call" 2 'gh pr create --title "x" && git add -f y'

echo ""
echo "=== REQ-007 AC-1 to AC-3: other first words stay blocked ==="
check "REQ-007 AC-1: sh -c" 2 'sh -c "git add $F"'
check "REQ-007 AC-2: eval" 2 'eval "git add $F"'
check "REQ-007 AC-3: another gh subcommand" 2 'gh api repos/x --jq "git add $F"'

echo ""
echo "=== REQ-008 AC-1 to AC-3: separator forms stay blocked ==="
check "REQ-008 AC-1: a subshell" 2 'gh pr create --title "x"; (git add $F)'
check "REQ-008 AC-2: a brace group" 2 'gh pr create --title "x"; { git add $F; }'
check "REQ-008 AC-3: a case pattern" 2 'gh pr create --title "x"; case x in y) git add $F;; esac'

echo ""
echo "=== REQ-009 AC-1 and AC-2: redirect and brace expansion forms stay blocked ==="
check "REQ-009 AC-1: a redirect" 2 'gh pr create --title "x"; git add $F > out.txt'
check "REQ-009 AC-2: a brace expansion" 2 'gh pr create --title "x"; git add {-f,y}'

echo ""
echo "=== REQ-010 AC-1: an ANSI-C quote with an escaped closing quote stays blocked ==="
ANSI_CALL="gh pr create --title \$'x\\'' \$(git add \$F) ''"
check "REQ-010 AC-1: a hidden substitution after an escaped quote" 2 "$ANSI_CALL"

echo ""
echo "=== Unchanged: an unterminated quote and a plain call keep today's result ==="
check "an unterminated quote with a variable add" 2 'gh pr create --title "x git add $F'
check "a plain gh pr create call" 0 'gh pr create --title "x" --body-file $B'

print_summary
