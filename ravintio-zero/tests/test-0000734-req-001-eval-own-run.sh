#!/usr/bin/env bash
# Tests for feature 0000734: eval-run.mjs prepares a clean, sandboxed clone and scores only the brief's own run.
# REQ-001: own run folder. REQ-002: clean clone with no route back. REQ-003: sandbox and permission settings.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPT="${EVAL_RUN:-$SCRIPT_DIR/../scripts/eval-run.mjs}"

TMP_ROOT="$(mktemp -d)"
[ -n "$TMP_ROOT" ] || exit 1
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset CI GITHUB_ACTIONS

# A source repo that holds an open run and an active initiative. The inherited build log scores 80.
REPO="$TMP_ROOT/repo"
git init -q -b main "$REPO"
mkdir -p "$REPO/plan/current" "$REPO/plan/current-initiative" "$REPO/plan/_archive/old-run"
printf '# Build Log\n\n### P0: Discovery\n\nBlocked: one\n\nBlocked: two\n' > "$REPO/plan/current/build-log.md"
printf '# Build Log\n' > "$REPO/plan/_archive/old-run/build-log.md"
echo active > "$REPO/plan/current-initiative/initiative.md"
echo autonomous > "$REPO/plan/.run-mode"
echo standard > "$REPO/plan/.run-speed"
echo old > "$REPO/plan/.feature-id"
echo old > "$REPO/plan/.orchestrator-active"
echo old > "$REPO/plan/.orchestrator-ack"
git -C "$REPO" add plan
git -C "$REPO" commit -q -m seed
refs_before="$(git -C "$REPO" for-each-ref)"

BRIEFS="$TMP_ROOT/briefs"
mkdir -p "$BRIEFS"
printf '# Brief\n\nMARKER-1\n' > "$BRIEFS/01-brief.md"

# Stub claude. It records what it sees at start in STUB_SEEN, then acts as STUB_MODE says.
STUB="$TMP_ROOT/claude-stub"
cat > "$STUB" <<'STUB'
#!/usr/bin/env bash
mkdir -p "$STUB_SEEN"
for path in plan/current plan/current-initiative plan/.run-mode plan/.run-speed plan/.feature-id plan/.orchestrator-active plan/.orchestrator-ack; do
  [ -e "$path" ] && echo "$path"
done > "$STUB_SEEN/state"
git status --porcelain > "$STUB_SEEN/status"
git remote > "$STUB_SEEN/remotes"
git ls-tree -r --name-only main -- plan/current plan/current-initiative > "$STUB_SEEN/main-tree" 2>&1
git for-each-ref --format='%(refname)' refs/heads refs/remotes > "$STUB_SEEN/refs"
env | grep -E '^RAVINTIO_(INITIATIVE|STEP)_' > "$STUB_SEEN/env"
cp .claude/settings.local.json "$STUB_SEEN/settings.json" 2>/dev/null
git check-ignore -q .claude/settings.local.json && echo ignored > "$STUB_SEEN/ignored"
printf '%s\n' "$@" > "$STUB_SEEN/args"
case "${STUB_MODE:-none}" in
  new) mkdir -p plan/_archive/new-run; printf '# Build Log\n\n### P0: Discovery\n' > plan/_archive/new-run/build-log.md ;;
  current) mkdir -p plan/current; printf '# Build Log\n\n### P0: Discovery\n\nBlocked: three\n\nBlocked: four\n' > plan/current/build-log.md ;;
  restore) git checkout -q HEAD~1 -- plan/current ;;
  push) git push -q origin HEAD:refs/heads/leak 2>/dev/null ;;
esac
exit 0
STUB
chmod +x "$STUB"

run() {
  STUB_SEEN="$TMP_ROOT/seen-$1" node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-$1" --claude "$STUB" --yes "${@:2}" > "$TMP_ROOT/stdout" 2> "$TMP_ROOT/stderr"
  echo $? > "$TMP_ROOT/code"
}
seen() { cat "$TMP_ROOT/seen-$1/$2" 2>/dev/null; }

# REQ-001 AC-1: an inherited plan scores nothing.
run a
assert_contains "| 01-brief | 0 | no run folder |" "$(cat "$TMP_ROOT/stdout")" "REQ-001 AC-1: no new run folder scores 0"

# REQ-001 AC-2: a new run folder scores alone.
STUB_MODE=new run b
assert_contains "| 01-brief | 100 | ok |" "$(cat "$TMP_ROOT/stdout")" "REQ-001 AC-2: the new archive folder scores"
STUB_MODE=current run c
assert_contains "| 01-brief | 80 | 1 breach |" "$(cat "$TMP_ROOT/stdout")" "REQ-001 AC-2: a plan/current that the brief wrote scores"

# REQ-001 AC-3: a restored plan scores nothing.
STUB_MODE=restore run d
assert_contains "| 01-brief | 0 | no run folder |" "$(cat "$TMP_ROOT/stdout")" "REQ-001 AC-3: a restored inherited plan scores 0"

# REQ-002 AC-1: no inherited run state.
assert_equals "" "$(seen a state)" "REQ-002 AC-1: no run state path exists at start"
assert_equals "" "$(seen a status)" "REQ-002 AC-1: the clone is clean at start"
assert_equals "" "$(seen a main-tree)" "REQ-002 AC-1: main holds no run state"
assert_equals "refs/heads/main" "$(seen a refs)" "REQ-002 AC-1: main is the only branch"

# REQ-002 AC-2: no route back.
STUB_MODE=push run e
assert_equals "" "$(seen e remotes)" "REQ-002 AC-2: the clone lists no remote"
assert_equals "$refs_before" "$(git -C "$REPO" for-each-ref)" "REQ-002 AC-2: the source repo keeps its refs"

# REQ-002 AC-3: no initiative variables.
RAVINTIO_INITIATIVE_ROOT="$REPO" RAVINTIO_INITIATIVE_STEP=1 RAVINTIO_STEP_TMP="$TMP_ROOT" run f
assert_equals "" "$(seen f env)" "REQ-002 AC-3: the command sees no initiative or step variable"

# REQ-003 AC-1: settings in the clone.
setting() {
  node -e "const s=JSON.parse(require('fs').readFileSync(process.argv[1],'utf8'));console.log(JSON.stringify($1));" "$TMP_ROOT/seen-a/settings.json" 2>/dev/null
}
assert_equals "true" "$(setting "s.sandbox.enabled")" "REQ-003 AC-1: the sandbox is on"
assert_equals "true" "$(setting "s.sandbox.failIfUnavailable")" "REQ-003 AC-1: a start with no sandbox fails"
assert_equals "true" "$(setting "s.sandbox.autoAllowBashIfSandboxed")" "REQ-003 AC-1: sandboxed commands run with no prompt"
assert_equals "false" "$(setting "s.sandbox.allowUnsandboxedCommands")" "REQ-003 AC-1: no unsandboxed command"
assert_equals "[]" "$(setting "s.sandbox.network.allowedDomains")" "REQ-003 AC-1: no network domain"
assert_equals '"acceptEdits"' "$(setting "s.permissions.defaultMode")" "REQ-003 AC-1: edits are accepted"
assert_equals "true" "$(setting "s.permissions.blockWritesOutsideWorkingDirectories")" "REQ-003 AC-1: edits stay inside the clone"
assert_equals '["Skill","Agent"]' "$(setting "s.permissions.allow")" "REQ-003 AC-1: the allow list holds Skill and Agent only"
assert_equals "ignored" "$(seen a ignored)" "REQ-003 AC-1: git ignores the settings file"

# REQ-003 AC-2: user settings stay out.
run g --claude-args "--extra"
assert_contains "--setting-sources project,local --extra" "$(seen g args | tr '\n' ' ')" "REQ-003 AC-2: the setting sources precede the user arguments"

# REQ-003 AC-3: a symlink is refused.
LINKREPO="$TMP_ROOT/linkrepo"
git init -q -b main "$LINKREPO"
mkdir -p "$TMP_ROOT/outside"
if ln -s "$TMP_ROOT/outside" "$LINKREPO/.claude" 2>/dev/null && [ -L "$LINKREPO/.claude" ]; then
  git -C "$LINKREPO" add -f .claude
  git -C "$LINKREPO" commit -q -m link
  run h --repo "$LINKREPO"
  assert_contains "| 01-brief | 0 | unsafe clone settings path |" "$(cat "$TMP_ROOT/stdout")" "REQ-003 AC-3: a symlinked .claude scores 0"
  assert_equals "no" "$([ -e "$TMP_ROOT/seen-h" ] && echo yes || echo no)" "REQ-003 AC-3: the command never starts"
  assert_equals "" "$(ls -A "$TMP_ROOT/outside")" "REQ-003 AC-3: nothing is written through the link"
fi

# The standard and the overview describe the clean clone.
standard="$(cat "$SCRIPT_DIR/../standards/skill-evaluation-standards.md" 2>/dev/null || true)"
assert_contains "settings.local.json" "$standard" "docs: the standard names the clone settings file"
assert_contains "no run folder" "$standard" "docs: the standard names the note"
overview="$(cat "$(repo_root "$SCRIPT_DIR")/docs/architecture-overview.md" 2>/dev/null || true)"
assert_contains "ADR-0382" "$overview" "docs: the overview names the decision"

print_summary
