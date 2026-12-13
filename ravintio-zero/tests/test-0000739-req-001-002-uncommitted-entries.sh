#!/usr/bin/env bash
# 0000739 req-001: initiative-status.mjs warns about uncommitted backlog entries.
# 0000739 req-002: backlog-uncommitted.mjs renumbers the entries that clash.
#
# Every fixture is a real git repo in a temporary folder. The work tree sits on feat/demo,
# where .next-id is 0000060. The initiative branch holds .next-id 0000100 and the folder
# 0000090-merged-entry. A script that reads the work tree for the counter fails here.
# A fixture has no remote, or its origin is a path in the temporary folder. No case uses the network.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/git-isolation.sh"

STATUS="$ZERO_DIR/scripts/initiative-status.mjs"
WORK="$(mktemp -d -t ravintio_0000739_XXXXXX)"
require_workspace "$WORK"
isolate_git_env
exit_on_signal
trap 'rm -rf "$WORK"; remove_git_isolation' EXIT
# A personal ignore file would change which folders git lists.
export XDG_CONFIG_HOME="$WORK/xdg"

BRANCH="initiative/0000001-demo"
WARN="I-C Run: status: warning:"
PLAIN="$WARN uncommitted backlog entry plan/backlog"
NO_LIST="$WARN could not list uncommitted backlog entries"

# gitc <repo> <args...>: git with an explicit identity and no hooks.
gitc() {
  local d="$1"; shift
  git -C "$d" -c user.email=t@example.com -c user.name=Tester -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"
}

# chart <root> <branch field>: an active chart with two steps.
chart() {
  mkdir -p "$1/plan/current-initiative"
  {
    printf -- '---\nstatus: active\nposition: 2\n---\n# Initiative\n\n**Branch:** %s\n\n## Steps\n\n' "$2"
    printf '| Step | Feature id | Title | Bump | Version | Status |\n|---|---|---|---|---|---|\n'
    printf '| 1 | 0000002-feat-1 | Title 1 | minor | 1.1.0 | merged |\n'
    printf '| 2 | 0000003-feat-2 | Title 2 | minor | 1.2.0 | pending |\n'
  } > "$1/plan/current-initiative/initiative.md"
}

# entry <root> <folder name>: a backlog folder that holds one file.
entry() {
  mkdir -p "$1/plan/backlog/$2"
  printf 'SECRET-ENTRY-TEXT\n' > "$1/plan/backlog/$2/entry.md"
}

counter() { mkdir -p "$1/plan/backlog"; printf '%s\n' "$2" > "$1/plan/backlog/.next-id"; }

commit_all() { gitc "$1" add -A && gitc "$1" commit -q --allow-empty -m "$2"; }

# make_repo <name>: prints the repo path.
make_repo() {
  local d="$WORK/$1"
  mkdir -p "$d"
  git init -q "$d"
  gitc "$d" symbolic-ref HEAD refs/heads/feat/demo
  chart "$d" "$BRANCH"
  counter "$d" 0000060
  entry "$d" 0000050-tracked
  printf '# Backlog\n' > "$d/plan/backlog/index.md"
  printf 'plan/backlog/0000210-ignored/\n' > "$d/.gitignore"
  commit_all "$d" "base"
  gitc "$d" switch -q -c "$BRANCH"
  counter "$d" 0000100
  entry "$d" 0000090-merged-entry
  commit_all "$d" "merged entry"
  gitc "$d" switch -q feat/demo
  echo "$d"
}

# set_origin_ref <repo> <counter> [folder]: points refs/remotes/origin/<branch> at a commit
# that sits on top of the local branch. Call it before the case adds untracked folders.
set_origin_ref() {
  gitc "$1" switch -q -c sibling "$BRANCH"
  counter "$1" "$2"
  [ -z "${3:-}" ] || entry "$1" "$3"
  commit_all "$1" "sibling"
  gitc "$1" update-ref "refs/remotes/origin/$BRANCH" HEAD
  gitc "$1" switch -q feat/demo
  gitc "$1" branch -q -D sibling
}

# run <root>: sets OUT, CODE, and WARNINGS (the warning lines, sorted).
run() {
  OUT="$(node "$STATUS" --root "$1" 2>&1)"
  CODE=$?
  WARNINGS="$(printf '%s\n' "$OUT" | LC_ALL=C grep "^$WARN" | LC_ALL=C sort)"
}

# view <label>: the rest of the status view printed and the script exited 0.
view() {
  assert_exit_zero "$CODE" "$1: exits 0"
  assert_contains "I-C Run: status: driver stopped" "$OUT" "$1: driver line"
  assert_contains "I-C Run: status: merged 1, ready 0, running 0, pending 1 of 2" "$OUT" "$1: counts line"
  assert_contains "I-C Run: status: no live stops" "$OUT" "$1: stops line"
}

echo "=== req-001 AC-1: one untracked entry above the counter ==="
R="$(make_repo a)"
entry "$R" 0000200-new-entry
run "$R"
view "req-001 AC-1"
assert_equals "$PLAIN/0000200-new-entry" "$WARNINGS" "req-001 AC-1: one warning line names the folder"
assert_not_contains "SECRET-ENTRY-TEXT" "$OUT" "req-001 AC-1: entry content never printed"

echo "=== req-001 AC-1: one line for each untracked folder ==="
R="$(make_repo b)"
entry "$R" 0000201-first
entry "$R" 0000202-second
entry "$R" notes-without-id
run "$R"
assert_equals "$PLAIN/0000201-first
$PLAIN/0000202-second
$PLAIN/notes-without-id" "$WARNINGS" "req-001 AC-1: three folders give three lines"

echo "=== req-001 AC-1: nothing untracked gives no warning ==="
R="$(make_repo c)"
run "$R"
view "req-001 AC-1 clean"
assert_equals "" "$WARNINGS" "req-001 AC-1: a clean repo prints no warning line"
entry "$R" 0000210-ignored
mkdir -p "$R/plan/backlog/0000211-empty"
printf 'more\n' > "$R/plan/backlog/0000050-tracked/notes.md"
gitc "$R" rm -q --cached plan/backlog/index.md plan/backlog/.next-id
run "$R"
view "req-001 AC-1 quiet"
assert_equals "" "$WARNINGS" "req-001 AC-1: tracked, ignored, empty, index.md, and .next-id give no warning"

echo "=== req-001 AC-2: a used id that the branch holds ==="
R="$(make_repo d)"
entry "$R" 0000090-local-entry
run "$R"
view "req-001 AC-2"
assert_equals "$PLAIN/0000090-local-entry: id 0000090 is at or below $BRANCH .next-id 0000100; $BRANCH holds plan/backlog/0000090-merged-entry" \
  "$WARNINGS" "req-001 AC-2: the line names the counter and the folder on the branch"

echo "=== req-001 AC-2: at or below the counter, with no other folder ==="
R="$(make_repo e)"
entry "$R" 0000070-below
entry "$R" 0000100-equal
entry "$R" 0000101-above
run "$R"
assert_equals "$PLAIN/0000070-below: id 0000070 is at or below $BRANCH .next-id 0000100
$PLAIN/0000100-equal: id 0000100 is at or below $BRANCH .next-id 0000100
$PLAIN/0000101-above" "$WARNINGS" "req-001 AC-2: below and equal clash, above does not"

echo "=== req-001 AC-2: the branch holds the same folder name ==="
R="$(make_repo f)"
entry "$R" 0000090-merged-entry
run "$R"
assert_equals "$PLAIN/0000090-merged-entry: id 0000090 is at or below $BRANCH .next-id 0000100" \
  "$WARNINGS" "req-001 AC-2: the same name is not a different folder"

echo "=== req-001 AC-2: the origin ref holds the higher counter ==="
R="$(make_repo g)"
set_origin_ref "$R" 0000300 0000200-sibling
entry "$R" 0000200-local
run "$R"
assert_equals "$PLAIN/0000200-local: id 0000200 is at or below $BRANCH .next-id 0000300; $BRANCH holds plan/backlog/0000200-sibling" \
  "$WARNINGS" "req-001 AC-2: the higher origin counter wins"

echo "=== req-001 AC-2: the local ref holds the higher counter ==="
R="$(make_repo h)"
gitc "$R" update-ref "refs/remotes/origin/$BRANCH" feat/demo
entry "$R" 0000080-local
run "$R"
assert_equals "$PLAIN/0000080-local: id 0000080 is at or below $BRANCH .next-id 0000100" \
  "$WARNINGS" "req-001 AC-2: the higher local counter wins"

echo "=== req-001 AC-2: only the origin ref exists ==="
R="$(make_repo i)"
set_origin_ref "$R" 0000100
gitc "$R" branch -q -D "$BRANCH"
entry "$R" 0000090-local-entry
run "$R"
assert_equals "$PLAIN/0000090-local-entry: id 0000090 is at or below $BRANCH .next-id 0000100; $BRANCH holds plan/backlog/0000090-merged-entry" \
  "$WARNINGS" "req-001 AC-2: the origin ref alone gives the claim"

echo "=== req-001 AC-3: a root with no .git entry ==="
PARENT="$(make_repo j)"
R="$PARENT/nested"
chart "$R" "$BRANCH"
counter "$R" 0000060
entry "$R" 0000070-local
run "$R"
view "req-001 AC-3 no repo"
assert_equals "" "$WARNINGS" "req-001 AC-3: no .git entry gives no warning line"

echo "=== req-001 AC-3: git fails in a repo ==="
R="$(make_repo k)"
entry "$R" 0000070-local
rm -rf "$R/.git"
printf 'this is not a gitfile\n' > "$R/.git"
run "$R"
view "req-001 AC-3 broken repo"
assert_equals "$NO_LIST" "$WARNINGS" "req-001 AC-3: exactly one warning line"
assert_not_contains "fatal:" "$OUT" "req-001 AC-3: no raw git error"

echo "=== req-001 AC-3: the initiative branch has no ref ==="
R="$(make_repo l)"
gitc "$R" branch -q -D "$BRANCH"
entry "$R" 0000050-local
run "$R"
view "req-001 AC-3 no ref"
assert_equals "$PLAIN/0000050-local" "$WARNINGS" "req-001 AC-3: no ref claims no clash"

echo "=== req-001 AC-3: the chart holds a bad branch name ==="
# feat/demo exists and its counter is above the id, so an unchecked name would claim a clash.
R="$(make_repo m)"
chart "$R" feat/demo
entry "$R" 0000030-local
run "$R"
view "req-001 AC-3 bad branch"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: a bad branch name claims no clash"
chart "$R" '--output=pwned'
run "$R"
view "req-001 AC-3 option as branch"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: an option as branch name claims no clash"

echo "=== req-001 AC-3: the counter on the branch is not a number ==="
R="$(make_repo n)"
gitc "$R" switch -q "$BRANCH"
counter "$R" 00x0100
commit_all "$R" "bad counter"
gitc "$R" switch -q feat/demo
entry "$R" 0000030-local
run "$R"
view "req-001 AC-3 bad counter"
assert_equals "$PLAIN/0000030-local" "$WARNINGS" "req-001 AC-3: a bad counter claims no clash"
assert_not_contains "00x0100" "$OUT" "req-001 AC-3: the raw counter is not printed"

echo "=== req-001: control characters in a folder name ==="
R="$(make_repo o)"
entry "$R" "$(printf '0000200-a\033b\nc\td\177e')"
run "$R"
view "req-001 control characters"
assert_equals "$PLAIN/0000200-a b c d e" "$WARNINGS" "req-001: control characters become spaces"
assert_equals "4" "$(printf '%s\n' "$OUT" | wc -l | tr -d ' ')" "req-001: a newline in a name adds no output line"

echo "=== req-001: a long folder name is cut ==="
R="$(make_repo p)"
LONG="0000200-$(printf 'x%.0s' $(seq 1 222))"
entry "$R" "$LONG"
run "$R"
assert_equals "$PLAIN/${LONG:0:200}" "$WARNINGS" "req-001: the name is cut to 200 characters"

echo "=== req-001: the status script writes nothing ==="
R="$(make_repo q)"
set_origin_ref "$R" 0000300
entry "$R" 0000090-local-entry
state() {
  gitc "$1" --no-optional-locks status --porcelain --untracked-files=all
  gitc "$1" for-each-ref
  gitc "$1" symbolic-ref HEAD
}
files() { (cd "$1" && find . -type f -exec cksum {} + | LC_ALL=C sort); }
STATE_BEFORE="$(state "$R")"
FILES_BEFORE="$(files "$R")"
run "$R"
FILES_AFTER="$(files "$R")"
assert_contains "$PLAIN/0000090-local-entry" "$WARNINGS" "req-001: the run reached the detection"
assert_equals "$FILES_BEFORE" "$FILES_AFTER" "req-001: no file changes, .git included"
assert_equals "$STATE_BEFORE" "$(state "$R")" "req-001: git status and refs stay"

echo "=== req-001: repo config and the environment don't steer git ==="
R="$(make_repo s)"
printf '#!/bin/sh\ntouch "%s"\n' "$WORK/fsmonitor-ran" > "$WORK/fsmonitor.sh"
chmod +x "$WORK/fsmonitor.sh"
entry "$R" 0000200-new-entry
gitc "$R" config core.fsmonitor "$WORK/fsmonitor.sh"
OUT="$(GIT_DIR="$WORK/none" node "$STATUS" --root "$R" 2>&1)"
assert_contains "$PLAIN/0000200-new-entry" "$OUT" "req-001: an inherited GIT_DIR hides no entry"
assert_equals "no" "$([ -e "$WORK/fsmonitor-ran" ] && echo yes || echo no)" "req-001: core.fsmonitor runs no command"

# --- req-002: the renumber helper ----------------------------------------------------------

HELPER="$ZERO_DIR/scripts/backlog-uncommitted.mjs"
SAYS="backlog-uncommitted:"
NO_CLASH="$SAYS no uncommitted entry clashes"
NO_FETCH="$SAYS warning: could not fetch $BRANCH. Using the local refs"
STOP="I-E Delivery: Blocked:"

# helper <root> [args...]: sets HOUT and HCODE.
helper() {
  local root="$1"; shift
  HOUT="$(node "$HELPER" --root "$root" "$@" 2>&1)"
  HCODE=$?
}

# said <prefix>: the output lines that start with the prefix, sorted.
said() { printf '%s\n' "$HOUT" | LC_ALL=C grep "^$1" | LC_ALL=C sort; }

# would <name> <id> <counter>: the preview line for one entry.
would() { printf '%s would renumber plan/backlog/%s (id %s is at or below %s .next-id %s)' "$SAYS" "$1" "$2" "$BRANCH" "$3"; }

# new_name <old folder name>: the folder name that the output gives for it, or nothing.
new_name() { printf '%s\n' "$HOUT" | sed -n "s|^$SAYS renumbered plan/backlog/$1 to plan/backlog/||p"; }

# above <id> <floor>: yes if the id has seven digits and is above the floor.
above() {
  if [[ "$1" =~ ^[0-9]{7}$ ]] && [ "$((10#$1))" -gt "$((10#$2))" ]; then echo yes; else echo no; fi
}

there() { if [ -e "$1" ] || [ -L "$1" ]; then echo yes; else echo no; fi; }

# renumbered <label> <root> <old name> <base counter>: the folder moved to a fresh id.
renumbered() {
  local new id
  new="$(new_name "$3")"
  id="${new%%-*}"
  assert_equals "yes" "$(above "$id" "$4")" "$1: $3 gets an id above $4"
  assert_equals "$id-${3#*-}" "$new" "$1: $3 keeps its slug"
  assert_equals "yes" "$([ -n "$new" ] && [ -d "$2/plan/backlog/$new" ] && echo yes || echo no)" "$1: the new folder of $3 exists"
  assert_equals "no" "$(there "$2/plan/backlog/$3")" "$1: the old folder $3 is gone"
}

# put <root> <path> <printf format> [args...]: writes one file.
put() {
  local file="$1/$2"; shift 2
  mkdir -p "$(dirname "$file")"
  # shellcheck disable=SC2059
  printf "$@" > "$file"
}

# same_bytes <label> <file> <printf format> [args...]: the file holds exactly these bytes.
same_bytes() {
  local label="$1" file="$2"; shift 2
  # shellcheck disable=SC2059
  printf "$@" > "$WORK/expected"
  assert_equals "yes" "$(cmp -s "$WORK/expected" "$file" && echo yes || echo no)" "$label"
}

links() {
  find . -type l -exec sh -c 'for l; do printf "link %s %s\n" "$l" "$(readlink "$l")"; done' _ {} +
}
# snapshot <dir>: every file and link, .git included.
snapshot() { (cd "$1" && { find . -type f -exec cksum {} +; links; } | LC_ALL=C sort); }
# worktree <dir>: every file and link outside .git.
worktree() { snapshot "$1" | LC_ALL=C grep -v ' \./\.git/'; }

# blocked <label> <root> [args...]: the run exits 1 with a Blocked line and changes no file.
blocked() {
  local label="$1" root="$2" before; shift 2
  before="$(snapshot "$root")"
  helper "$root" "$@"
  assert_equals "1" "$HCODE" "$label: exits 1"
  assert_contains "$STOP" "$(said "$STOP")" "$label: prints a Blocked line"
  assert_equals "$before" "$(snapshot "$root")" "$label: changes no file"
}

# add_origin <repo> <name>: a local bare repo as origin that holds the initiative branch.
add_origin() {
  git init -q --bare "$WORK/$2.git"
  gitc "$1" remote add origin "$WORK/$2.git"
  gitc "$1" push -q origin "refs/heads/$BRANCH:refs/heads/$BRANCH"
}

# advance_origin <repo> <counter>: origin moves ahead, and the local origin ref stays stale.
advance_origin() {
  gitc "$1" switch -q -c sibling "$BRANCH"
  counter "$1" "$2"
  commit_all "$1" "sibling"
  gitc "$1" push -q origin "sibling:refs/heads/$BRANCH"
  gitc "$1" update-ref "refs/remotes/origin/$BRANCH" "refs/heads/$BRANCH"
  gitc "$1" switch -q feat/demo
  gitc "$1" branch -q -D sibling
}

echo "=== req-002 AC-1: three clashing entries and cross-references ==="
R="$(make_repo r2a)"
put "$R" plan/backlog/0000050-tracked/ref.md 'See 0000090.\n'
put "$R" plan/backlog/index.md '# Backlog\n\n0000090 merged entry\n'
commit_all "$R" "tracked references"
put "$R" plan/backlog/0000090-alpha/entry.md 'id: 0000090\n'
put "$R" plan/backlog/0000095-beta/entry.md 'Needs 0000090 (plan/backlog/0000090-alpha), not 0000095.\r\nKeep 10000090, 00000901, 0000050.\nEnds 0000100'
put "$R" plan/backlog/0000095-beta/docs/deep.md '0000090,0000090 caf\351 0000100\n'
put "$R" plan/backlog/0000100-gamma/entry.md 'nothing to change\n'
put "$R" plan/backlog/0000101-keep/entry.md 'See 0000095.\n'
put "$R" plan/backlog/0000102-Upper/entry.md 'plain\n'
put "$R" plan/backlog/0000103-keep/entry.md 'plain\n'
put "$R" plan/backlog/0000050-tracked/draft.md '0000090\n'
put "$R" plan/backlog/loose.md '0000090\n'
put "$R" plan/notes.md '0000090\n'
# Everything outside the untracked entry folders, without the counter.
outside() {
  worktree "$1" | LC_ALL=C grep -Ev ' \./plan/backlog/([0-9]{7}-(alpha|beta|gamma|keep|Upper)/|\.next-id$)'
}
OUTSIDE_BEFORE="$(outside "$R")"
REFS_BEFORE="$(gitc "$R" for-each-ref; gitc "$R" rev-parse HEAD)"
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 AC-1: exits 0"
renumbered "req-002 AC-1" "$R" 0000090-alpha 0000100
renumbered "req-002 AC-1" "$R" 0000095-beta 0000100
renumbered "req-002 AC-1" "$R" 0000100-gamma 0000100
NA="$(new_name 0000090-alpha)"; A="${NA%%-*}"
NB="$(new_name 0000095-beta)"; B="${NB%%-*}"
NC="$(new_name 0000100-gamma)"; C="${NC%%-*}"
assert_equals "3" "$(said "$SAYS renumbered " | grep -c .)" "req-002 AC-1: three renumber lines"
assert_equals "6" "$(printf '%s\n' "$A" "$B" "$C" 0000101 0000102 0000103 | grep . | LC_ALL=C sort -u | grep -c .)" \
  "req-002 AC-1: fresh ids differ from each other and from the ids that untracked folders keep"
for K in 0000101-keep 0000102-Upper 0000103-keep; do
  assert_equals "yes" "$(there "$R/plan/backlog/$K/entry.md")" "req-002 AC-1: $K stays in place"
done
same_bytes "req-002 AC-1: an entry's own id changes" "$R/plan/backlog/$NA/entry.md" 'id: %s\n' "$A"
same_bytes "req-002 AC-1: the cross-reference names the new id, and longer digit runs stay" "$R/plan/backlog/$NB/entry.md" \
  'Needs %s (plan/backlog/%s-alpha), not %s.\r\nKeep 10000090, 00000901, 0000050.\nEnds %s' "$A" "$A" "$B" "$C"
same_bytes "req-002 AC-1: a nested file changes, and other bytes stay" "$R/plan/backlog/$NB/docs/deep.md" \
  '%s,%s caf\351 %s\n' "$A" "$A" "$C"
same_bytes "req-002 AC-1: an entry that keeps its id gets the new reference" "$R/plan/backlog/0000101-keep/entry.md" 'See %s.\n' "$B"
assert_equals "$(printf '%s\n' "$SAYS rewrote plan/backlog/0000101-keep/entry.md" "$SAYS rewrote plan/backlog/$NA/entry.md" \
  "$SAYS rewrote plan/backlog/$NB/docs/deep.md" "$SAYS rewrote plan/backlog/$NB/entry.md" | LC_ALL=C sort)" \
  "$(said "$SAYS rewrote ")" "req-002 AC-1: one line names each rewritten file"
same_bytes "req-002 AC-1: the tracked entry that names the old id stays byte for byte" "$R/plan/backlog/0000050-tracked/ref.md" 'See 0000090.\n'
assert_equals "$OUTSIDE_BEFORE" "$(outside "$R")" "req-002 AC-1: no file outside the untracked entries changes, index.md included"
NEXT="$(cat "$R/plan/backlog/.next-id")"
for ID in "$A" "$B" "$C"; do
  assert_equals "yes" "$(above "$NEXT" "${ID:-9999999}")" "req-002 AC-1: the counter is past the used id ${ID:-missing}"
done
assert_equals "$REFS_BEFORE" "$(gitc "$R" for-each-ref; gitc "$R" rev-parse HEAD)" "req-002 AC-1: no commit and no ref change"
assert_equals "" "$(gitc "$R" diff --cached --name-only)" "req-002 AC-1: nothing is staged"
assert_equals "plan/backlog/.next-id" "$(gitc "$R" diff --name-only)" "req-002 AC-1: the counter is the one tracked file that changes"

echo "=== req-002: a second apply run ==="
BEFORE="$(snapshot "$R")"
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 second run: exits 0"
assert_equals "$NO_CLASH" "$(said "$SAYS" | grep -vF "$NO_FETCH")" "req-002 second run: reports no clash"
assert_equals "$BEFORE" "$(snapshot "$R")" "req-002 second run: changes nothing"

echo "=== req-002: the status view after the renumber ==="
run "$R"
assert_equals "$(printf '%s\n' "$PLAIN/$NA" "$PLAIN/$NB" "$PLAIN/$NC" "$PLAIN/0000101-keep" "$PLAIN/0000102-Upper" \
  "$PLAIN/0000103-keep" | LC_ALL=C sort)" "$WARNINGS" "req-002 status: the renumbered entries carry no clash claim"

echo "=== req-002 AC-2: the preview prints the plan ==="
R="$(make_repo r2b)"
entry "$R" 0000070-below
entry "$R" 0000100-equal
entry "$R" 0000101-above
entry "$R" 0000080-Upper_Case
entry "$R" notes-without-id
put "$R" plan/backlog/0000101-above/ref.md '0000070\n'
BEFORE="$(snapshot "$R")"
helper "$R"
assert_exit_zero "$HCODE" "req-002 AC-2 preview: exits 0"
assert_equals "$(would 0000070-below 0000070 0000100)
$(would 0000100-equal 0000100 0000100)
$SAYS would rewrite plan/backlog/0000101-above/ref.md (1 match)" "$(printf '%s\n' "$HOUT" | LC_ALL=C sort)" \
  "req-002 AC-2 preview: one line for each clashing entry with a valid slug, one for each rewrite, and no other line"
assert_equals "$BEFORE" "$(snapshot "$R")" "req-002 AC-2 preview: writes nothing, .git included"
HOUT="$(cd "$R" && node "$HELPER" 2>&1)"
assert_contains "$(would 0000070-below 0000070 0000100)" "$HOUT" "req-002 AC-2 preview: the root defaults to the current folder"

echo "=== req-002: importing the module runs nothing ==="
HOUT="$(cd "$R" && HELPER_PATH="$HELPER" node --input-type=module -e 'const { pathToFileURL } = await import("node:url"); await import(pathToFileURL(process.env.HELPER_PATH).href);' 2>&1)"
HCODE=$?
assert_exit_zero "$HCODE" "req-002 import: exits 0"
assert_equals "" "$HOUT" "req-002 import: prints nothing"
assert_equals "$BEFORE" "$(snapshot "$R")" "req-002 import: changes nothing"

echo "=== req-002 AC-2: no clash ==="
R="$(make_repo r2c)"
for CASE in "clean repo" "entry above the counter"; do
  [ "$CASE" = "clean repo" ] || entry "$R" 0000200-new-entry
  BEFORE="$(snapshot "$R")"
  helper "$R"
  assert_exit_zero "$HCODE" "req-002 AC-2 $CASE: preview exits 0"
  assert_equals "$NO_CLASH" "$HOUT" "req-002 AC-2 $CASE: preview says that nothing clashes"
  helper "$R" --apply
  assert_exit_zero "$HCODE" "req-002 AC-2 $CASE: apply exits 0"
  assert_contains "$NO_CLASH" "$HOUT" "req-002 AC-2 $CASE: apply says that nothing clashes"
  assert_equals "$BEFORE" "$(snapshot "$R")" "req-002 AC-2 $CASE: changes nothing"
done

echo "=== req-002: the preview uses the local refs ==="
R="$(make_repo r2d)"
add_origin "$R" r2d
advance_origin "$R" 0000300
entry "$R" 0000090-local-entry
entry "$R" 0000200-local
BEFORE="$(snapshot "$R")"
helper "$R"
assert_equals "$(would 0000090-local-entry 0000090 0000100)" "$HOUT" "req-002 preview: a stale origin ref gives the counter"
assert_equals "$BEFORE" "$(snapshot "$R")" "req-002 preview: runs no fetch and writes nothing"

echo "=== req-002: apply fetches the initiative branch first ==="
LOCAL_TIP="$(gitc "$R" rev-parse "refs/heads/$BRANCH")"
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 fetch: exits 0"
assert_equals "$(git -C "$WORK/r2d.git" rev-parse "refs/heads/$BRANCH")" "$(gitc "$R" rev-parse "refs/remotes/origin/$BRANCH")" \
  "req-002 fetch: the stale origin ref is updated"
assert_equals "$LOCAL_TIP" "$(gitc "$R" rev-parse "refs/heads/$BRANCH")" "req-002 fetch: the local branch stays"
renumbered "req-002 fetch" "$R" 0000090-local-entry 0000300
renumbered "req-002 fetch" "$R" 0000200-local 0000300
assert_equals "" "$(said "$NO_FETCH")" "req-002 fetch: no warning after a good fetch"
assert_equals "" "$(gitc "$R" diff --cached --name-only)" "req-002 fetch: nothing is staged"

echo "=== req-002: apply continues when the fetch fails ==="
for CASE in "no origin" "unreachable origin"; do
  R="$(make_repo "r2e-${CASE%% *}")"
  [ "$CASE" = "no origin" ] || gitc "$R" remote add origin "$WORK/missing.git"
  entry "$R" 0000090-local-entry
  helper "$R" --apply
  assert_exit_zero "$HCODE" "req-002 $CASE: exits 0"
  assert_equals "$NO_FETCH" "$(said "$NO_FETCH")" "req-002 $CASE: warns once"
  renumbered "req-002 $CASE" "$R" 0000090-local-entry 0000100
done

echo "=== req-002: a base counter far above the local counter ==="
R="$(make_repo r2f)"
gitc "$R" switch -q "$BRANCH"
counter "$R" 0002500
commit_all "$R" "far counter"
gitc "$R" switch -q feat/demo
entry "$R" 0000090-local-entry
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 far counter: exits 0"
renumbered "req-002 far counter" "$R" 0000090-local-entry 0002500
NEW="$(new_name 0000090-local-entry)"
assert_equals "yes" "$(above "$(cat "$R/plan/backlog/.next-id")" "$(printf '%s' "${NEW:-9999999}" | cut -c1-7)")" \
  "req-002 far counter: the counter is past the used id"

echo "=== req-002: binary files and large files stay ==="
R="$(make_repo r2g)"
entry "$R" 0000090-local-entry
put "$R" plan/backlog/0000090-local-entry/blob.bin '0000090\000%s\n' 0000090
{ printf '0000090\n'; head -c 1100000 /dev/zero | tr '\0' x; } > "$R/plan/backlog/0000090-local-entry/large.txt"
{ printf '0000090\n'; head -c 900000 /dev/zero | tr '\0' x; } > "$R/plan/backlog/0000090-local-entry/medium.txt"
BIN="$(cksum < "$R/plan/backlog/0000090-local-entry/blob.bin")"
LARGE="$(cksum < "$R/plan/backlog/0000090-local-entry/large.txt")"
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 file kinds: exits 0"
renumbered "req-002 file kinds" "$R" 0000090-local-entry 0000100
NEW="$(new_name 0000090-local-entry)"
DIR="$R/plan/backlog/${NEW:-missing}"
assert_equals "$BIN" "$(cksum 2>/dev/null < "$DIR/blob.bin")" "req-002 file kinds: a file with NUL stays"
assert_equals "$LARGE" "$(cksum 2>/dev/null < "$DIR/large.txt")" "req-002 file kinds: a file over 1 MB stays"
assert_equals "${NEW%%-*}" "$(head -n 1 "$DIR/medium.txt" 2>/dev/null)" "req-002 file kinds: a file under 1 MB changes"
assert_not_contains "blob.bin" "$(said "$SAYS rewrote ")" "req-002 file kinds: no rewrite line for the binary file"
assert_not_contains "large.txt" "$(said "$SAYS rewrote ")" "req-002 file kinds: no rewrite line for the large file"

echo "=== req-002 AC-3: symlinks ==="
mkdir -p "$WORK/target-dir"
printf '0000090\n' > "$WORK/target-dir/file.md"
TARGET_BEFORE="$(snapshot "$WORK/target-dir")"
R="$(make_repo r2h)"
entry "$R" 0000090-local-entry
ln -s "$WORK/target-dir/file.md" "$R/plan/backlog/0000090-local-entry/link.md"
blocked "req-002 AC-3 link in a clashing entry" "$R" --apply
R="$(make_repo r2i)"
entry "$R" 0000090-local-entry
entry "$R" 0000200-above
mkdir -p "$R/plan/backlog/0000200-above/docs"
ln -s "$WORK/target-dir" "$R/plan/backlog/0000200-above/docs/linked"
blocked "req-002 AC-3 nested folder link in another entry" "$R" --apply
R="$(make_repo r2j)"
entry "$R" 0000090-local-entry
ln -s "$WORK/target-dir" "$R/plan/backlog/0000070-linked-entry"
blocked "req-002 AC-3 the entry folder is a link" "$R" --apply
R="$(make_repo r2k)"
entry "$R" 0000090-local-entry
mv "$R/plan/backlog" "$WORK/real-backlog"
ln -s "$WORK/real-backlog" "$R/plan/backlog"
REAL_BEFORE="$(snapshot "$WORK/real-backlog")"
blocked "req-002 AC-3 plan/backlog is a link" "$R" --apply
assert_equals "$REAL_BEFORE" "$(snapshot "$WORK/real-backlog")" "req-002 AC-3 plan/backlog is a link: the target stays"
assert_equals "$TARGET_BEFORE" "$(snapshot "$WORK/target-dir")" "req-002 AC-3 links: the link targets stay"

echo "=== req-002 AC-3: no readable counter on the initiative branch ==="
R="$(make_repo r2l)"
rm "$R/plan/current-initiative/initiative.md"
entry "$R" 0000030-local
blocked "req-002 AC-3 no chart" "$R" --apply
chart "$R" feat/demo
blocked "req-002 AC-3 bad branch name" "$R" --apply
chart "$R" '--output=pwned'
blocked "req-002 AC-3 option as branch name" "$R" --apply
chart "$R" "$BRANCH"
gitc "$R" branch -q -D "$BRANCH"
blocked "req-002 AC-3 no ref" "$R" --apply
R="$(make_repo r2m)"
gitc "$R" switch -q "$BRANCH"
counter "$R" 00x0100
commit_all "$R" "bad counter"
gitc "$R" switch -q feat/demo
entry "$R" 0000030-local
blocked "req-002 AC-3 bad counter" "$R" --apply

echo "=== req-002 AC-3: git can't list the files ==="
R="$(make_repo r2n)"
entry "$R" 0000070-local
rm -rf "$R/.git"
printf 'this is not a gitfile\n' > "$R/.git"
blocked "req-002 AC-3 broken repo" "$R" --apply
assert_not_contains "fatal:" "$HOUT" "req-002 AC-3 broken repo: no raw git error"

echo "=== req-002: a bad argument ==="
R="$(make_repo r2o)"
entry "$R" 0000090-local-entry
blocked "req-002 unknown option" "$R" --apply --bogus
blocked "req-002 stray word" "$R" apply
blocked "req-002 --root with no value" "$R" --apply --root

# no_root_path <label> <root>...: the output holds none of these roots, as given or resolved.
no_root_path() {
  local label="$1" root; shift
  for root in "$@"; do
    assert_not_contains "$root" "$HOUT" "$label: no root path in the output"
    assert_not_contains "$(cd "$root" && pwd -P)" "$HOUT" "$label: no resolved root path in the output"
  done
}

echo "=== req-002: a held counter lock gives paths from the root ==="
R="$(make_repo r2p)"
entry "$R" 0000090-local-entry
: > "$R/plan/backlog/.next-id.lock"
# The root goes in through a link, so the given path and the resolved path differ.
ln -s "$R" "$WORK/r2p-link"
for GIVEN in "$R" "$WORK/r2p-link"; do
  blocked "req-002 held lock at ${GIVEN##*/}" "$GIVEN" --apply
  assert_contains "the lock at plan/backlog/.next-id.lock is held" "$(said "$STOP")" \
    "req-002 held lock at ${GIVEN##*/}: the line names the lock from the root"
  assert_equals "yes" "$(there "$R/plan/backlog/0000090-local-entry/entry.md")" "req-002 held lock at ${GIVEN##*/}: no folder is renamed"
  no_root_path "req-002 held lock at ${GIVEN##*/}" "$GIVEN" "$R"
done

echo "=== req-002: a read-only entry folder stops the run before any write ==="
if [ "$(id -u)" -eq 0 ]; then
  echo "  skip: root can write to a read-only folder"
else
  R="$(make_repo r2q)"
  put "$R" plan/backlog/0000090-local-entry/entry.md 'id: 0000090\n'
  chmod a-w "$R/plan/backlog/0000090-local-entry"
  blocked "req-002 read-only entry" "$R" --apply
  chmod u+w "$R/plan/backlog/0000090-local-entry"
  assert_contains "plan/backlog/0000090-local-entry" "$(said "$STOP")" "req-002 read-only entry: the line names the folder"
  no_root_path "req-002 read-only entry" "$R"
fi

echo "=== req-002: two clashing entries share one id ==="
R="$(make_repo r2r)"
put "$R" plan/backlog/0000095-one/entry.md 'id: 0000095\n'
put "$R" plan/backlog/0000095-two/entry.md 'id: 0000095\n'
put "$R" plan/backlog/0000200-above/ref.md 'See 0000095.\n'
helper "$R" --apply
assert_exit_zero "$HCODE" "req-002 shared id: exits 0"
renumbered "req-002 shared id" "$R" 0000095-one 0000100
renumbered "req-002 shared id" "$R" 0000095-two 0000100
ONE="$(new_name 0000095-one)"
TWO="$(new_name 0000095-two)"
assert_equals "2" "$(printf '%s\n' "${ONE%%-*}" "${TWO%%-*}" | grep . | LC_ALL=C sort -u | grep -c .)" \
  "req-002 shared id: the fresh ids differ"
same_bytes "req-002 shared id: a reference in the first entry stays" "$R/plan/backlog/${ONE:-missing}/entry.md" 'id: 0000095\n'
same_bytes "req-002 shared id: a reference in the second entry stays" "$R/plan/backlog/${TWO:-missing}/entry.md" 'id: 0000095\n'
same_bytes "req-002 shared id: a reference in another entry stays" "$R/plan/backlog/0000200-above/ref.md" 'See 0000095.\n'
assert_equals "$SAYS warning: two or more clashing entries share id 0000095. References to 0000095 stay as they are" \
  "$(said "$SAYS warning: two or more")" "req-002 shared id: one warning line"

echo "=== req-002: apply refuses a folder name it can't renumber ==="
R="$(make_repo r2s)"
entry "$R" 0000090-local-entry
entry "$R" 0000095-Upper_Case
blocked "req-002 unfit name" "$R" --apply
assert_contains "plan/backlog/0000095-Upper_Case" "$(said "$STOP")" "req-002 unfit name: the line names the folder"
assert_equals "yes" "$(there "$R/plan/backlog/0000090-local-entry/entry.md")" "req-002 unfit name: no folder is renamed"
assert_equals "0000060" "$(cat "$R/plan/backlog/.next-id")" "req-002 unfit name: the counter stays"

echo "=== req-001 and req-002: the standard names the warning and the helper ==="
assert_rule rm-status-view "initiative-status.mjs" "uncommitted"
assert_rule rm-delivery-renumber "backlog-uncommitted.mjs" "--apply" "coordinator PR"

print_summary
