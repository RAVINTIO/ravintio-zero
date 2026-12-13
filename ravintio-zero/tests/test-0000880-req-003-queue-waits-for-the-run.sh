#!/usr/bin/env bash
# Tests for feature 0000880 REQ-003: the merge queue waits for the pipeline run (0000812).
# AC-1: a finished run lets the queue merge, and the wait gets the head branch and commit.
# AC-2: a failed run stops the queue with no merge.
# AC-3: a conflict stops the queue with no merge.
# The world has a bare remote, a clone, a fake `gh` whose checks all pass, and a stub wait script.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/queue-archive.sh"

TOOL="${MQ_TOOL:-$SCRIPT_DIR/../scripts/merge-queue.mjs}"
WORK="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/queue-run.XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
export GIT_CEILING_DIRECTORIES="$WORK"
unset MQ_PIPELINE_WAIT_BIN

CHART_REL="plan/current-initiative/initiative.md"
BASE="initiative/0000360-backlog-sweep"
HEAD_BR="feat/0000401-first-thing"

write_gh_shim() {
  cat > "$1" <<'SHIM'
#!/usr/bin/env bash
D="$FAKE_GH_DIR"
echo "$*" >> "$D/calls.log"
[ "$1" = "pr" ] || exit 2
sub="$2"; k="$3"
case "$sub" in
  view)
    if [[ "$*" == *mergeCommit* ]]; then
      printf '{"mergeCommit":{"oid":"%s"}}\n' "$(cat "$D/pr-$k.merge")"
    elif [[ "$*" == *headRefOid* ]]; then
      real="$(git --git-dir "$FAKE_REMOTE" rev-parse "refs/heads/$(cat "$D/pr-$k.head")")"
      printf '{"headRefOid":"%s","mergeable":"MERGEABLE","mergeStateStatus":"CLEAN"}\n' "$real"
    else
      printf '{"title":"%s","headRefName":"%s","baseRefName":"%s"}\n' \
        "$(cat "$D/pr-$k.title")" "$(cat "$D/pr-$k.head")" "$(cat "$D/pr-$k.base")"
    fi ;;
  checks)
    echo '[{"name":"ci","bucket":"pass"}]' ;;
  merge)
    head="$(cat "$D/pr-$k.head")"; base="$(cat "$D/pr-$k.base")"
    t="$(mktemp -d "$D/m.XXXXXX")"
    git clone -q --branch "$base" "$FAKE_REMOTE" "$t/c" || exit 1
    cd "$t/c" || exit 1
    git merge --squash "origin/$head" >/dev/null || exit 1
    git commit -q -m "$(cat "$D/pr-$k.title")" || exit 1
    git rev-parse HEAD > "$D/pr-$k.merge"
    git push -q origin "$base" || exit 1
    git push -q origin --delete "$head" || exit 1
    rm -rf "$t" ;;
  *) exit 2 ;;
esac
SHIM
  chmod +x "$1"
}

# The stub wait. It logs its arguments and PIPELINE_WAIT_SECONDS, prints STUB_LINE, and exits STUB_EXIT.
write_wait_stub() {
  cat > "$1" <<'STUB'
#!/usr/bin/env bash
echo "args: $*" >> "$FAKE_GH_DIR/wait.log"
echo "seconds: ${PIPELINE_WAIT_SECONDS:-unset}" >> "$FAKE_GH_DIR/wait.log"
echo "${STUB_LINE:-pipeline-wait: passed: 1 workflow run(s) finished}"
exit "${STUB_EXIT:-0}"
STUB
  chmod +x "$1"
}

# make_world NAME: sets W, CLONE, REMOTE, GH_BIN, WAIT_BIN, FAKE_GH_DIR
make_world() {
  W="$WORK/$1"; REMOTE="$W/remote.git"; CLONE="$W/clone"; FAKE_GH_DIR="$W/gh"
  mkdir -p "$FAKE_GH_DIR"
  git init -q --bare -b main "$REMOTE"
  git clone -q "$REMOTE" "$CLONE" 2>/dev/null
  (
    cd "$CLONE" || exit 1
    git checkout -q -b "$BASE"
    mkdir -p docs ravintio-zero plan/current-initiative
    printf -- '---\nversion: "0.57.0"\n---\n# About\n\n| Version | `0.57.0` |\n' > docs/about.md
    printf 'id: demo\nversion: "0.57.0"\n' > product.yml
    printf 'id: demo\nversion: "0.57.0"\n' > ravintio-zero/component.yml
    cat > "$CHART_REL" <<'CHART'
# Initiative: demo

**Status:** active
**Position:** 1

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status |
|------|------------|-------|-----------------|------|---------|--------|
| 1 | 0000401-first-thing | First thing | 0000001 | minor | | pending |
CHART
    git add -A && git commit -q -m "base" && git push -q origin "$BASE"
    git checkout -q -b "$HEAD_BR"
    echo "step 1" > step-1.txt
    add_step_archive 1
    git add -A && git commit -q -m "feat: step 1" && git push -q origin "$HEAD_BR"
    git checkout -q "$BASE"
  ) >/dev/null 2>&1
  write_gh_shim "$W/gh-bin"
  write_wait_stub "$W/wait-bin"
  GH_BIN="$W/gh-bin"
  WAIT_BIN="$W/wait-bin"
  echo "0000401: First thing" > "$FAKE_GH_DIR/pr-11.title"
  echo "$HEAD_BR" > "$FAKE_GH_DIR/pr-11.head"
  echo "$BASE" > "$FAKE_GH_DIR/pr-11.base"
}

run_mq() {
  OUT="$(GH_BIN="$GH_BIN" FAKE_GH_DIR="$FAKE_GH_DIR" FAKE_REMOTE="$REMOTE" MQ_PIPELINE_WAIT_BIN="$WAIT_BIN" \
    STUB_EXIT="${STUB_EXIT:-0}" STUB_LINE="${STUB_LINE:-}" \
    MQ_POLL_MS=10 MQ_TIMEOUT_MS=20000 node "$TOOL" "$@" 2>&1)"
  CODE=$?
}

merges() { grep -c '^pr merge' "$FAKE_GH_DIR/calls.log" || true; }

echo ""
echo "=== REQ-003 AC-1: a finished run lets the queue merge ==="
make_world finished
run_mq run --step 1 --pr 11 --root "$CLONE"
HEAD_SHA="$(git --git-dir "$REMOTE" rev-parse "refs/heads/$HEAD_BR" 2>/dev/null || true)"
WAITS="$(cat "$FAKE_GH_DIR/wait.log" 2>/dev/null || true)"
assert_equals "0" "$CODE" "REQ-003 AC-1: the queue merges ($OUT)"
assert_contains "merged PR #11" "$OUT" "REQ-003 AC-1: the queue reports the merge"
assert_contains "args: --branch $HEAD_BR --sha " "$WAITS" "REQ-003 AC-1: the wait gets the head branch and commit flags"
assert_contains "seconds: 20" "$WAITS" "REQ-003 AC-1: the wait gets its limit from MQ_TIMEOUT_MS"

echo ""
echo "=== REQ-003 AC-2: a failed run stops the queue ==="
make_world failed
STUB_EXIT=1 STUB_LINE="pipeline-wait: failed: workflow RAVINTIO Strict Pipeline did not succeed" \
  run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "REQ-003 AC-2: the queue stops"
assert_contains "pipeline-wait: failed" "$OUT" "REQ-003 AC-2: the stop names the wait line"
assert_equals "0" "$(merges)" "REQ-003 AC-2: the queue never merges"

echo ""
echo "=== REQ-003 AC-3: a conflict stops the queue ==="
make_world conflict
STUB_EXIT=2 STUB_LINE="pipeline-wait: conflict: PR #11 conflicts with its base" \
  run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "REQ-003 AC-3: the queue stops"
assert_contains "pipeline-wait: conflict" "$OUT" "REQ-003 AC-3: the stop names the wait line"
assert_equals "0" "$(merges)" "REQ-003 AC-3: the queue never merges"

print_summary
