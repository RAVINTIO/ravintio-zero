#!/usr/bin/env bash
# Tests for feature 0000734: eval-run.mjs prepares a clean, sandboxed clone and scores only the brief's own run.
# REQ-001: own run folder. REQ-002: clean clone with no route back. REQ-003: sandbox and permission settings.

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
seed_eval_pack "$REPO"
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
env | grep -E '^(GIT_DIR|GIT_WORK_TREE|GH_TOKEN|GITHUB_TOKEN|NPM_TOKEN|SSH_AUTH_SOCK)=' | cut -d= -f1 > "$STUB_SEEN/leaked"
git reflog --all > "$STUB_SEEN/reflog" 2>/dev/null
cp .claude/settings.local.json "$STUB_SEEN/settings.json" 2>/dev/null
git check-ignore -q .claude/settings.local.json && echo ignored > "$STUB_SEEN/ignored"
printf '%s\n' "$@" > "$STUB_SEEN/args"
case "${STUB_MODE:-none}" in
  new) mkdir -p plan/_archive/new-run; printf '# Build Log\n\n### P0: Discovery\n' > plan/_archive/new-run/build-log.md ;;
  current) mkdir -p plan/current; printf '# Build Log\n\n### P0: Discovery\n\nBlocked: three\n\nBlocked: four\n' > plan/current/build-log.md ;;
  restore) git checkout -q HEAD~1 -- plan/current ;;
  push) git push -q origin HEAD:refs/heads/leak 2>/dev/null ;;
  copy) cp -r plan/_archive/old-run plan/_archive/copied-run ;;
  link) ln -s "$STUB_TARGET" plan/_archive/linked-run ;;
  plant)
    case "$PWD" in
      */01-brief/repo) ln -s "$STUB_TARGET/victim" ../claude-output.txt
        ln -s "$STUB_TARGET/victim" ../../results.json
        ln -s "$STUB_TARGET" ../../02-brief ;;
    esac ;;
esac
exit 0
STUB
chmod +x "$STUB"

run() {
  STUB_SEEN="$TMP_ROOT/seen-$1" node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-$1" --claude "$STUB" --yes \
    --pass-env STUB_SEEN --pass-env STUB_MODE --pass-env STUB_TARGET "${@:2}" > "$TMP_ROOT/stdout" 2> "$TMP_ROOT/stderr"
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

# Security: a copied or linked run folder scores nothing.
STUB_MODE=copy run i
assert_contains "| 01-brief | 0 | no run folder |" "$(cat "$TMP_ROOT/stdout")" "REQ-001: a copy of an archived run scores 0"
mkdir -p "$TMP_ROOT/foreign"
printf '# Build Log\n\n### P0: Discovery\n' > "$TMP_ROOT/foreign/build-log.md"
STUB_MODE=link STUB_TARGET="$TMP_ROOT/foreign" run j
assert_contains "| 01-brief | 0 | no run folder |" "$(cat "$TMP_ROOT/stdout")" "REQ-001: a linked run folder scores 0"

# Security: an inherited GIT_DIR never reaches the source repo.
git -C "$REPO" remote add keep "$TMP_ROOT/nowhere"
refs_before="$(git -C "$REPO" for-each-ref)"
GIT_DIR="$REPO/.git" run k
assert_contains "| 01-brief | 0 | no run folder |" "$(cat "$TMP_ROOT/stdout")" "REQ-002: the brief still runs with GIT_DIR set"
assert_equals "$refs_before" "$(git -C "$REPO" for-each-ref)" "REQ-002: GIT_DIR leaves the source refs alone"
assert_equals "keep" "$(git -C "$REPO" remote)" "REQ-002: GIT_DIR leaves the source remotes alone"
assert_equals "" "$(seen k leaked)" "REQ-002: the command sees no GIT_DIR"

# Security: tokens stay out, and the reflog holds no source path.
GH_TOKEN=x GITHUB_TOKEN=x NPM_TOKEN=x SSH_AUTH_SOCK="$TMP_ROOT/sock" run l
assert_equals "" "$(seen l leaked)" "REQ-002: the command sees no push token or agent socket"
assert_not_contains "$REPO" "$(seen l reflog)" "REQ-002: the reflog names no source path"

# Security: the settings also travel on the command line, and web tools and credential folders are denied.
assert_equals '["WebFetch","WebSearch","Read(~/.ssh/**)","Read(~/.aws/**)","Read(~/.config/gh/**)"]' "$(setting "s.permissions.deny")" "REQ-003: web tools and credential reads are denied"
assert_equals '["~/.ssh","~/.aws","~/.config/gh"]' "$(setting "s.sandbox.filesystem.denyRead")" "REQ-003: the sandbox denies credential folders"
assert_equals "true" "$(setting "s.sandbox.network.strictAllowlist")" "REQ-003: an unlisted domain is denied"
args_a="$(seen a args | tr '\n' ' ')"
assert_contains "--strict-mcp-config" "$args_a" "REQ-003: no user MCP server loads"
assert_contains '--settings {"sandbox":{"enabled":true' "$args_a" "REQ-003: the command line holds the settings"

# Security: the runner follows no link that a brief plants in the output folder.
TWO="$TMP_ROOT/briefs-two"
mkdir -p "$TWO" "$TMP_ROOT/target"
printf 'one\n' > "$TWO/01-brief.md"
printf 'two\n' > "$TWO/02-brief.md"
echo untouched > "$TMP_ROOT/target/victim"
STUB_MODE=plant STUB_TARGET="$TMP_ROOT/target" run m --briefs "$TWO"
assert_equals "untouched" "$(cat "$TMP_ROOT/target/victim")" "REQ-002: a planted output link is not followed"
assert_contains "| 02-brief | 0 | unsafe output path |" "$(cat "$TMP_ROOT/stdout")" "REQ-002: a planted brief folder scores 0"
assert_equals "victim" "$(ls -A "$TMP_ROOT/target")" "REQ-002: nothing is written through a planted folder"

# The standard and the overview describe the clean clone.
standard="$(cat "$SCRIPT_DIR/../standards/skill-evaluation-standards.md" 2>/dev/null || true)"
assert_contains "settings.local.json" "$standard" "docs: the standard names the clone settings file"
assert_contains "no run folder" "$standard" "docs: the standard names the note"
overview="$(cat "$(repo_root "$SCRIPT_DIR")/docs/architecture-overview.md" 2>/dev/null || true)"
assert_contains "ADR-0384" "$overview" "docs: the overview names the decision"

print_summary
