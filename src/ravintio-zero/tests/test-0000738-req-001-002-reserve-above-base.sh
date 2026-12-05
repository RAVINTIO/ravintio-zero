#!/usr/bin/env bash
# 0000738 req-001 and req-002: reserve-id.mjs reserves above the counter on the initiative branch.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

RESERVE="$ZERO_DIR/scripts/reserve-id.mjs"
TMP="$(mktemp -d -t ravintio_0000738_XXXXXX)"
[ -n "$TMP" ] || exit 1
trap 'rm -rf "$TMP"' EXIT
BRANCH="initiative/0000999-demo"

ident() {
  git -C "$1" config user.email t@example.com
  git -C "$1" config user.name Tester
}

# write_chart <repo> <status> <branch>
write_chart() {
  mkdir -p "$1/plan/current-initiative"
  printf -- '---\ntitle: "Initiative"\nstatus: "%s"  # proposed | active\n---\n# Initiative\n\n**Branch:** %s\n' "$2" "$3" \
    > "$1/plan/current-initiative/initiative.md"
}

# make_world <name> <base backlog> <base adr> [status] [chart branch]
# An origin whose initiative branch holds the base counters, and a clone "work" on a feat branch.
make_world() {
  local w="$TMP/$1" seed
  seed="$w/seed"
  mkdir -p "$seed/plan/backlog" "$seed/docs/adr"
  git init -q --bare "$w/origin.git"
  git -C "$seed" init -q
  ident "$seed"
  git -C "$seed" checkout -q -b "$BRANCH"
  printf '0000100\n' > "$seed/plan/backlog/.next-id"
  printf '0382\n' > "$seed/docs/adr/.next-id"
  write_chart "$seed" "${4:-active}" "${5:-$BRANCH}"
  git -C "$seed" add -A
  git -C "$seed" commit -q -m "seed"
  git -C "$seed" remote add origin "$w/origin.git"
  git -C "$seed" push -q origin "$BRANCH"
  git clone -q -b "$BRANCH" "$w/origin.git" "$w/work" 2>/dev/null
  ident "$w/work"
  git -C "$w/work" checkout -q -b feat/demo
  # A sibling step merges after the clone, so only origin holds the new counters.
  printf '%s\n' "$2" > "$seed/plan/backlog/.next-id"
  printf '%s\n' "$3" > "$seed/docs/adr/.next-id"
  git -C "$seed" commit -q --allow-empty -am "sibling"
  git -C "$seed" push -q origin "$BRANCH"
}

# run <world> <args...>: sets OUT, ERR, and RC.
run() {
  local w="$TMP/$1"
  shift
  OUT="$(cd "$w/work" && node "$RESERVE" "$@" 2>"$w/err")"
  RC=$?
  ERR="$(cat "$w/err")"
}

counter() { tr -d '\n' < "$TMP/$1/work/$2"; }
flat() { printf '%s' "$1" | tr '\n' ' ' | sed 's/ $//'; }

echo "=== req-001 AC-1: the base counter is higher ==="
make_world a 0000120 0450
run a 2
assert_equals "0" "$RC" "req-001 AC-1: exit 0"
assert_equals "0000120 0000121" "$(flat "$OUT")" "req-001 AC-1: prints ids from the base value"
assert_equals "0000122" "$(counter a plan/backlog/.next-id)" "req-001 AC-1: the local counter holds base plus two"
assert_equals "" "$ERR" "req-001 AC-1: no warning"

echo "=== req-001 AC-2: the local counter is higher ==="
make_world b 0000120 0450
printf '0000200\n' > "$TMP/b/work/plan/backlog/.next-id"
run b
assert_equals "0000200" "$OUT" "req-001 AC-2: prints the local value"
assert_equals "0000201" "$(counter b plan/backlog/.next-id)" "req-001 AC-2: the local counter moves on"

echo "=== req-001 AC-3: origin can't be read ==="
# fallback <world> <label>
fallback() {
  run "$1"
  assert_equals "0" "$RC" "req-001 AC-3 ($2): exit 0"
  assert_equals "0000100" "$OUT" "req-001 AC-3 ($2): prints the local value"
  assert_contains "reserve-id: warning:" "$ERR" "req-001 AC-3 ($2): warns"
  assert_equals "1" "$(printf '%s\n' "$ERR" | wc -l | tr -d ' ')" "req-001 AC-3 ($2): one line"
}
make_world c 0000120 0450
git -C "$TMP/c/work" remote remove origin
fallback c "no origin"
make_world d 0000120 0450
git -C "$TMP/d/work" remote set-url origin "$TMP/d/nowhere.git"
fallback d "unreachable origin"
make_world e 0000120 0450
git -C "$TMP/e/origin.git" update-ref -d "refs/heads/$BRANCH"
fallback e "branch missing on origin"
make_world f 0000120 0450 active "--upload-pack=touch-pwned"
fallback f "bad branch name"
assert_not_contains "upload-pack" "$ERR" "req-001 AC-3 (bad branch name): the raw value is not printed"
make_world g 00x0120 0450
fallback g "base counter is not a number"
assert_not_contains "00x0120" "$ERR" "req-001 AC-3 (bad counter): the raw value is not printed"

echo "=== req-002 AC-1: the ADR counter ==="
make_world h 0000120 0450
run h --file docs/adr/.next-id
assert_equals "0450" "$OUT" "req-002 AC-1: prints the base ADR number"
assert_equals "0451" "$(counter h docs/adr/.next-id)" "req-002 AC-1: the local ADR counter moves on"
make_world i 0000120 0450
OUT="$(cd "$TMP" && node "$RESERVE" --file "$TMP/i/work/docs/adr/.next-id" 2>&1)"
assert_equals "0450" "$OUT" "req-002 AC-1: the repo of the counter file decides, not the current folder"
make_world j 0000120 0450
rm "$TMP/j/work/plan/backlog/.next-id"
run j --init
assert_equals "0000120" "$OUT" "req-002 AC-1: --init starts at the base value"

echo "=== req-002 AC-2: no active initiative ==="
make_world k 0000120 0450 delivered
git -C "$TMP/k/work" remote remove origin
run k
assert_equals "0000100" "$OUT" "req-002 AC-2: prints the local value"
assert_equals "" "$ERR" "req-002 AC-2: nothing on stderr"
make_world l 0000120 0450
rm -r "$TMP/l/work/plan/current-initiative"
run l
assert_equals "0000100" "$OUT" "req-002 AC-2: no chart, prints the local value"
assert_equals "" "$ERR" "req-002 AC-2: no chart, nothing on stderr"
make_world m 0000120 0450
mkdir -p "$TMP/m/work/other"
printf '0000007\n' > "$TMP/m/work/other/.next-id"
run m --file other/.next-id
assert_equals "0000007" "$OUT" "req-002 AC-2: a counter the base branch lacks keeps its value"
assert_equals "" "$ERR" "req-002 AC-2: a counter the base branch lacks gives no warning"

echo "=== req-002 AC-3: the read leaves git state alone ==="
make_world n 0000120 0450
N="$TMP/n/work"
refs_before="$(git -C "$N" for-each-ref; git -C "$N" rev-parse HEAD)"
fetch_before="$(cat "$N/.git/FETCH_HEAD" 2>/dev/null || echo absent)"
run n
assert_equals "0000120" "$OUT" "req-002 AC-3: the base value is read"
assert_equals "$refs_before" "$(git -C "$N" for-each-ref; git -C "$N" rev-parse HEAD)" "req-002 AC-3: every ref stays"
assert_equals "$fetch_before" "$(cat "$N/.git/FETCH_HEAD" 2>/dev/null || echo absent)" "req-002 AC-3: FETCH_HEAD stays"
assert_equals " M plan/backlog/.next-id" "$(git -C "$N" status --porcelain)" "req-002 AC-3: only the counter changes"

echo "=== req-001: hostile input from the repo ==="
# A tracked folder that looks like a bare repo must never supply git config.
make_world o 0000120 0450
O="$TMP/o/work"
git init -q --bare "$O/plan/backlog"
mkdir -p "$O/plan/backlog/wt"
git -C "$O/plan/backlog" config core.bare false
git -C "$O/plan/backlog" config core.worktree wt
git -C "$O/plan/backlog" config remote.origin.url "$TMP/o/origin.git"
git -C "$O/plan/backlog" config remote.origin.uploadpack "touch '$TMP/o/marker'; git-upload-pack"
write_chart "$O/plan/backlog/wt" active "$BRANCH"
run o
assert_equals "no" "$([ -e "$TMP/o/marker" ] && echo yes || echo no)" "req-001 hostile: an embedded bare repo runs no command"
assert_equals "0000100" "$OUT" "req-001 hostile: an embedded bare repo gives the local value"
make_world p 0000120 0450
P="$TMP/p/work/plan/current-initiative"
mv "$P/initiative.md" "$TMP/p/chart.md"
ln -s "$TMP/p/chart.md" "$P/initiative.md"
fallback p "chart is a symlink"
make_world q 999999999999000 0450
fallback q "base counter too wide"
assert_equals "0000101" "$(counter q plan/backlog/.next-id)" "req-001 hostile: the local counter keeps its width"
make_world r 9999999 0450
fallback r "base counter leaves no room"
make_world s 0000120 5
rm "$TMP/s/work/docs/adr/.next-id"
run s --init --file docs/adr/.next-id
assert_equals "0" "$RC" "req-002: --init with a short base counter succeeds"
make_world t 0000120 0450
OUT="$(cd "$TMP/t/work" && GIT_DIR="$TMP/t/none" node "$RESERVE" 2>&1)"
assert_equals "0000120" "$OUT" "req-001: an inherited GIT_DIR doesn't hide the base counter"

echo "=== req-001: the standard states the rule ==="
assert_rule rm-reserve-base "reserve-id.mjs" "initiative branch" "docs/adr/.next-id" "warns"

print_summary
