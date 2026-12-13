#!/usr/bin/env bash
# 0000883 req-004: backlog-uncommitted.mjs rereads before it writes, lists the rewrites in the
# preview, and names the old and new id of each renamed folder when a run fails.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/git-isolation.sh"

HELPER="$ZERO_DIR/scripts/backlog-uncommitted.mjs"
WORK="$(mktemp -d -t ravintio_0000883_004_XXXXXX)"
require_workspace "$WORK"
isolate_git_env
exit_on_signal
trap 'rm -rf "$WORK"; remove_git_isolation' EXIT
export XDG_CONFIG_HOME="$WORK/xdg"

BRANCH="initiative/0000001-demo"
SAYS="backlog-uncommitted:"

gitc() {
  local d="$1"; shift
  git -C "$d" -c user.email=t@example.com -c user.name=Tester -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"
}

# make_repo <name>: a work tree on feat/demo with .next-id 0000060. The initiative branch holds 0000100.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d/plan/current-initiative" "$d/plan/backlog"
  git init -q "$d"
  gitc "$d" symbolic-ref HEAD refs/heads/feat/demo
  printf -- '---\nstatus: active\nposition: 1\n---\n# Initiative\n\n**Branch:** %s\n' "$BRANCH" > "$d/plan/current-initiative/initiative.md"
  printf '0000060\n' > "$d/plan/backlog/.next-id"
  gitc "$d" add -A
  gitc "$d" commit -q -m base
  gitc "$d" switch -q -c "$BRANCH"
  printf '0000100\n' > "$d/plan/backlog/.next-id"
  gitc "$d" add -A
  gitc "$d" commit -q -m counter
  gitc "$d" switch -q feat/demo
  mkdir -p "$d/plan/backlog/0000090-alpha" "$d/plan/backlog/0000101-keep"
  printf 'id: 0000090\n' > "$d/plan/backlog/0000090-alpha/entry.md"
  printf 'See 0000090.\n' > "$d/plan/backlog/0000101-keep/entry.md"
  echo "$d"
}

echo "=== AC-2: the preview lists each rewrite and writes nothing ==="
R="$(make_repo a)"
OUT="$(node "$HELPER" --root "$R" 2>&1)"
assert_contains "$SAYS would renumber plan/backlog/0000090-alpha" "$OUT" "AC-2: the plan line stays"
assert_contains "$SAYS would rewrite plan/backlog/0000090-alpha/entry.md (1 match)" "$OUT" "AC-2: the entry that clashes is listed"
assert_contains "$SAYS would rewrite plan/backlog/0000101-keep/entry.md (1 match)" "$OUT" "AC-2: a reference in another entry is listed"
assert_equals "id: 0000090" "$(cat "$R/plan/backlog/0000090-alpha/entry.md")" "AC-2: the preview writes nothing"

echo "=== AC-1 and AC-3: a file that changed after the plan stops the run ==="
F="$WORK/fake"
mkdir -p "$F"
cp "$ZERO_DIR/scripts/backlog-uncommitted.mjs" "$ZERO_DIR/scripts/initiative-branch.mjs" "$F/"
cp "$ZERO_DIR/scripts/reserve-id.mjs" "$F/real-reserve-id.mjs"
cat > "$F/reserve-id.mjs" <<'JS'
// A stand-in that reserves the ids, then edits a file the way another session would.
import { execFileSync } from 'node:child_process';
import { appendFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
const real = join(dirname(fileURLToPath(import.meta.url)), 'real-reserve-id.mjs');
const out = execFileSync(process.execPath, [real, ...process.argv.slice(2)]);
appendFileSync(process.env.EDIT_FILE, 'edited by another session\n');
process.stdout.write(out);
JS
R="$(make_repo b)"
OUT="$(EDIT_FILE="$R/plan/backlog/0000101-keep/entry.md" node "$F/backlog-uncommitted.mjs" --root "$R" --apply 2>&1)"
CODE=$?
assert_equals "1" "$CODE" "AC-1: exit 1"
assert_contains "I-E Delivery: Blocked:" "$OUT" "AC-1: the blocked line"
assert_contains "plan/backlog/0000101-keep/entry.md changed since the plan" "$OUT" "AC-1: the line names the file"
assert_contains "edited by another session" "$(cat "$R/plan/backlog/0000101-keep/entry.md")" "AC-1: the new text stays"
assert_contains "See 0000090." "$(cat "$R/plan/backlog/0000101-keep/entry.md")" "AC-1: the stale rewrite never lands"
IDS="$(printf '%s' "$OUT" | grep -Eo 'Ids renumbered: 0000090 to 0000[0-9]{3}' | head -1)"
assert_contains "Ids renumbered: 0000090 to 0000" "$IDS" "AC-3: the failure line holds the old id and the new id"
