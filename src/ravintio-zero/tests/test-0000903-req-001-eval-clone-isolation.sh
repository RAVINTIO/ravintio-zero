#!/usr/bin/env bash
# Tests for feature 0000903: eval-run.mjs installs the pack in each clone, stops each brief's process
# group, and passes listed variables only.
# REQ-001: installed pack. REQ-002: process group stop. REQ-003: variable allowlist.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/eval-pack.sh"

SCRIPT="${EVAL_RUN:-$SCRIPT_DIR/../scripts/eval-run.mjs}"

TMP_ROOT="$(mktemp -d)"
[ -n "$TMP_ROOT" ] || exit 1
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset CI GITHUB_ACTIONS CLAUDE_CODE_USE_BEDROCK CLAUDE_CODE_USE_VERTEX

# make_repo <dir> builds a source repo that holds the stub pack.
make_repo() {
  git init -q -b main "$1"
  seed_eval_pack "$1"
  git -C "$1" commit -q -m seed
}
REPO="$TMP_ROOT/repo"
make_repo "$REPO"

BRIEFS="$TMP_ROOT/briefs"
mkdir -p "$BRIEFS"
printf '# Brief\n' > "$BRIEFS/01-brief.md"

# The stub writes what it sees to SEEN, a path that the test writes into the stub, then runs the body.
# make_stub <label> <body>
make_stub() {
  mkdir -p "$TMP_ROOT/seen-$1"
  cat > "$TMP_ROOT/stub-$1" <<STUB
#!/usr/bin/env bash
SEEN="$TMP_ROOT/seen-$1"
env > "\$SEEN/env"
cat .claude/skills/ravintio-orchestrator/SKILL.md > "\$SEEN/skill" 2>/dev/null
git status --porcelain > "\$SEEN/status"
git for-each-ref --format='%(refname)' refs/heads > "\$SEEN/refs"
git rev-parse HEAD main > "\$SEEN/heads"
$2
STUB
  chmod +x "$TMP_ROOT/stub-$1"
}

# run <label> [runner arguments]
run() {
  node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-$1" --claude "$TMP_ROOT/stub-$1" --yes "${@:2}" > "$TMP_ROOT/stdout" 2> "$TMP_ROOT/stderr"
  echo $? > "$TMP_ROOT/code"
}
seen() { cat "$TMP_ROOT/seen-$1/$2" 2>/dev/null; }
row() { grep '^| 01-brief' "$TMP_ROOT/stdout"; }
started() { [ -f "$TMP_ROOT/seen-$1/env" ] && echo yes || echo no; }
alive() { kill -0 "$1" 2>/dev/null && echo yes || echo no; }

# REQ-001 AC-1: the clone holds the installed skill of the ref, and it is clean.
make_stub a ""
run a
assert_contains "# skill ravintio-orchestrator" "$(seen a skill)" "REQ-001 AC-1: the command finds the installed skill"
assert_equals "" "$(seen a status)" "REQ-001 AC-1: the clone is clean after setup"

# REQ-001 AC-1: a setup that changes a file leaves a clean clone with main as the only branch.
REPO="$TMP_ROOT/repo-dirty"
make_repo "$REPO"
echo 'echo made > made-by-setup.txt' >> "$REPO/ravintio-zero/setup.sh"
git -C "$REPO" commit -q -am dirty
make_stub b ""
run b
assert_equals "" "$(seen b status)" "REQ-001 AC-1: a change by setup is committed"
assert_equals "refs/heads/main" "$(seen b refs)" "REQ-001 AC-1: main stays the only branch"
assert_equals "1" "$(seen b heads | sort -u | grep -c .)" "REQ-001 AC-1: main holds the setup commit"

# REQ-001 AC-1: the real setup makes an empty plan/current folder, which is no run state.
REPO="$TMP_ROOT/repo-folder"
make_repo "$REPO"
echo 'mkdir -p plan/current' >> "$REPO/ravintio-zero/setup.sh"
git -C "$REPO" commit -q -am folder
make_stub o ""
run o
assert_equals "yes" "$(started o)" "REQ-001 AC-1: a setup that makes plan/current still starts the command"

# REQ-001 AC-2: no setup, or a failed setup, starts no command.
REPO="$TMP_ROOT/repo-bare"
git init -q -b main "$REPO"
echo seed > "$REPO/seed.txt"
git -C "$REPO" add seed.txt
git -C "$REPO" commit -q -m seed
make_stub c ""
run c
assert_contains "| 01-brief | 0 | no pack setup |" "$(row)" "REQ-001 AC-2: a ref with no setup script scores 0"
assert_equals "no" "$(started c)" "REQ-001 AC-2: no command starts with no setup"
REPO="$TMP_ROOT/repo-fail"
make_repo "$REPO"
echo 'exit 3' >> "$REPO/ravintio-zero/setup.sh"
git -C "$REPO" commit -q -am fail
make_stub d ""
run d
assert_contains "| 01-brief | 0 | pack setup failed |" "$(row)" "REQ-001 AC-2: a failed setup scores 0"
assert_equals "no" "$(started d)" "REQ-001 AC-2: no command starts after a failed setup"

# REQ-001 AC-3: an installed skill that differs, or is absent, starts no command.
REPO="$TMP_ROOT/repo-differs"
make_repo "$REPO"
echo 'echo other > .claude/skills/ravintio-orchestrator/SKILL.md' >> "$REPO/ravintio-zero/setup.sh"
git -C "$REPO" commit -q -am differs
make_stub e ""
run e
assert_contains "| 01-brief | 0 | skill not installed from ref |" "$(row)" "REQ-001 AC-3: another skill text scores 0"
assert_equals "no" "$(started e)" "REQ-001 AC-3: no command starts with another skill text"
REPO="$TMP_ROOT/repo"
make_stub f ""
run f --skill no-such-skill
assert_contains "| 01-brief | 0 | skill not installed from ref |" "$(row)" "REQ-001 AC-3: an absent skill scores 0"

# REQ-002 AC-1: a process that the command leaves running stops.
make_stub g 'sleep 60 >/dev/null 2>&1 & echo $! > "$SEEN/pid"'
run g
assert_equals "no" "$(alive "$(seen g pid)")" "REQ-002 AC-1: a leftover process no longer runs"

# REQ-002 AC-1: a leftover process that holds the output pipe does not hold the runner.
make_stub h 'sleep 60 & echo $! > "$SEEN/pid"'
run h --timeout 30
assert_not_contains "timed out" "$(row)" "REQ-002 AC-1: a held pipe does not time the brief out"
assert_equals "no" "$(alive "$(seen h pid)")" "REQ-002 AC-1: the pipe holder no longer runs"

# REQ-002 AC-2: a timeout stops the command and its children.
make_stub i 'sleep 60 & echo $! > "$SEEN/pid"; sleep 60'
run i --timeout 3
assert_contains "| 01-brief | 0 | timed out |" "$(row)" "REQ-002 AC-2: the brief reads timed out"
assert_equals "no" "$(alive "$(seen i pid)")" "REQ-002 AC-2: the child of a timed out command no longer runs"

# REQ-002 AC-3: a signal to the runner stops the command.
make_stub j 'echo $$ > "$SEEN/pid"; sleep 60'
node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-j" --claude "$TMP_ROOT/stub-j" --yes >/dev/null 2>&1 &
RUNNER=$!
for _ in $(seq 1 200); do
  [ -s "$TMP_ROOT/seen-j/pid" ] && break
  sleep 0.1
done
kill -TERM "$RUNNER"
wait "$RUNNER"
assert_equals "1" "$?" "REQ-002 AC-3: the runner exits 1"
assert_equals "no" "$(alive "$(seen j pid)")" "REQ-002 AC-3: the command no longer runs"

# REQ-002 AC-3: a closed terminal sends SIGHUP, and a detached group gets no copy of it.
make_stub p 'echo $$ > "$SEEN/pid"; sleep 60'
node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-p" --claude "$TMP_ROOT/stub-p" --yes >/dev/null 2>&1 &
RUNNER=$!
for _ in $(seq 1 200); do
  [ -s "$TMP_ROOT/seen-p/pid" ] && break
  sleep 0.1
done
kill -HUP "$RUNNER"
wait "$RUNNER"
assert_equals "1" "$?" "REQ-002 AC-3: the runner exits 1 on SIGHUP"
assert_equals "no" "$(alive "$(seen p pid)")" "REQ-002 AC-3: the command no longer runs after SIGHUP"

# REQ-003 AC-1: a variable outside the list reaches neither setup nor the command.
REPO="$TMP_ROOT/repo-env"
make_repo "$REPO"
echo "env > '$TMP_ROOT/setup-env'" >> "$REPO/ravintio-zero/setup.sh"
git -C "$REPO" commit -q -am env
make_stub k ""
MY_SECRET=hidden ANTHROPIC_TEST=kept LC_TEST=kept AWS_TEST=cloud GOOGLE_TEST=cloud run k
assert_not_contains "MY_SECRET" "$(seen k env)" "REQ-003 AC-1: the command sees no unlisted variable"
assert_not_contains "MY_SECRET" "$(cat "$TMP_ROOT/setup-env" 2>/dev/null)" "REQ-003 AC-1: setup sees no unlisted variable"
assert_contains "ANTHROPIC_TEST=kept" "$(seen k env)" "REQ-003 AC-1: a model login variable passes"
assert_contains "LC_TEST=kept" "$(seen k env)" "REQ-003 AC-1: a locale variable passes"
assert_not_contains "AWS_TEST" "$(seen k env)" "REQ-003 AC-1: no AWS variable without Bedrock"
assert_not_contains "GOOGLE_TEST" "$(seen k env)" "REQ-003 AC-1: no Google variable without Vertex"
make_stub l ""
CLAUDE_CODE_USE_BEDROCK=1 CLAUDE_CODE_USE_VERTEX=1 AWS_TEST=cloud GOOGLE_TEST=cloud run l
assert_contains "AWS_TEST=cloud" "$(seen l env)" "REQ-003 AC-1: AWS variables pass with Bedrock"
assert_contains "GOOGLE_TEST=cloud" "$(seen l env)" "REQ-003 AC-1: Google variables pass with Vertex"

# REQ-003 AC-2: --pass-env adds one variable.
make_stub m ""
MY_SECRET=hidden OTHER=hidden run m --pass-env MY_SECRET
assert_contains "MY_SECRET=hidden" "$(seen m env)" "REQ-003 AC-2: the named variable passes"
assert_not_contains "OTHER=hidden" "$(seen m env)" "REQ-003 AC-2: no other variable passes"

# REQ-003 AC-3: --pass-env never adds a dropped name.
for name in GH_TOKEN gh_token SSH_AUTH_SOCK LANGFUSE_SECRET_KEY RAVINTIO_INITIATIVE_ROOT RAVINTIO_STEP_TMP GIT_DIR 'BAD=NAME'; do
  make_stub n ""
  run n --pass-env "$name"
  assert_equals "2 no" "$(cat "$TMP_ROOT/code") $(started n)" "REQ-003 AC-3: --pass-env $name exits 2"
done

print_summary
