#!/usr/bin/env bash
# Tests for feature 0000881, REQ-001 and REQ-002: the merge queue recovers runs that GitHub holds and
# reads the run conclusion when a check stays pending. The world matches test-0000483: a bare remote,
# a clone, and a fake `gh`. The fake reads its state from files in FAKE_GH_DIR.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/queue-archive.sh"

TOOL="${MQ_TOOL:-$SCRIPT_DIR/../scripts/merge-queue.mjs}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

CHART_REL="plan/current-initiative/initiative.md"
BASE="initiative/0000360-backlog-sweep"
HEAD_BR="feat/0000401-first-thing"

# The fake gh. Files in FAKE_GH_DIR steer it:
#   held      checks list nothing until the remote head moves past the first sha it saw
#   stuck     checks list one pending check for ever
#   runs.json the output of `gh run list`
write_gh_shim() {
  cat > "$1" <<'SHIM'
#!/usr/bin/env bash
D="$FAKE_GH_DIR"
echo "$*" >> "$D/calls.log"
if [ "$1" = "run" ] && [ "$2" = "list" ]; then
  cat "$D/runs.json"; exit 0
fi
[ "$1" = "pr" ] || exit 2
sub="$2"; k="$3"
bump() { local n; n="$(cat "$D/$1" 2>/dev/null || echo 0)"; n=$((n + 1)); echo "$n" > "$D/$1"; echo "$n"; }
real() { git --git-dir "$FAKE_REMOTE" rev-parse "refs/heads/$(cat "$D/pr-$k.head")"; }
case "$sub" in
  view)
    if [[ "$*" == *mergeCommit* ]]; then
      printf '{"mergeCommit":{"oid":"%s"}}\n' "$(cat "$D/pr-$k.merge")"
    elif [[ "$*" == *headRefOid* ]]; then
      printf '{"headRefOid":"%s","mergeable":"MERGEABLE","mergeStateStatus":"CLEAN"}\n' "$(real)"
    elif [[ "$*" != *baseRefName* && "$*" == *headRefName* ]]; then
      printf '{"headRefName":"%s"}\n' "$(cat "$D/pr-$k.head")"
    else
      printf '{"title":"%s","headRefName":"%s","baseRefName":"%s"}\n' \
        "$(cat "$D/pr-$k.title")" "$(cat "$D/pr-$k.head")" "$(cat "$D/pr-$k.base")"
    fi ;;
  checks)
    if [ -f "$D/stuck" ]; then echo '[{"name":"ci","bucket":"pending"}]'; exit 8; fi
    if [ -f "$D/held" ]; then
      if [ ! -f "$D/held-sha" ]; then real > "$D/held-sha"; fi
      if [ "$(real)" = "$(cat "$D/held-sha")" ]; then echo '[]'; exit 8; fi
    fi
    echo '[{"name":"ci","bucket":"pass"}]' ;;
  merge)
    head="$(cat "$D/pr-$k.head")"; base="$(cat "$D/pr-$k.base")"
    t="$(mktemp -d)"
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
  GH_BIN="$W/gh-bin"
  echo "0000401: First thing" > "$FAKE_GH_DIR/pr-11.title"
  echo "$HEAD_BR" > "$FAKE_GH_DIR/pr-11.head"
  echo "$BASE" > "$FAKE_GH_DIR/pr-11.base"
  echo '[]' > "$FAKE_GH_DIR/runs.json"
}

run_mq() {
  OUT="$(GH_BIN="$GH_BIN" FAKE_GH_DIR="$FAKE_GH_DIR" FAKE_REMOTE="$REMOTE" \
    MQ_POLL_MS=10 MQ_TIMEOUT_MS="${MQ_TIMEOUT_MS:-20000}" node "$TOOL" "$@" 2>&1)"
  CODE=$?
}

# recovery_commits: counts the empty recovery commits in the clone. The fake merge deletes the remote branch.
recovery_commits() {
  git -C "$CLONE" log --all --format=%s 2>/dev/null | grep -c "Start the CI runs that GitHub holds" || true
}

echo "=== REQ-001 AC-1: held runs lead to one empty commit and a second wait ==="
make_world held MERGEABLE
touch "$FAKE_GH_DIR/held"
echo '[{"databaseId":501,"status":"queued"},{"databaseId":502,"status":"queued"}]' > "$FAKE_GH_DIR/runs.json"
MQ_NOCHECKS_MS=300 run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "0" "$CODE" "AC-1: the queue exits 0 ($OUT)"
assert_equals "1" "$(recovery_commits)" "AC-1: the PR branch holds one recovery commit"

echo "=== REQ-001 AC-2: a second failed wait names the held run ids ==="
make_world heldtwice MERGEABLE
cat > "$FAKE_GH_DIR/../gh-bin2" <<'SHIM2'
#!/usr/bin/env bash
# Lists no check at any time. Delegates everything else to the main fake.
if [ "$1" = "pr" ] && [ "$2" = "checks" ]; then echo '[]'; exit 8; fi
exec "$REAL_GH" "$@"
SHIM2
chmod +x "$FAKE_GH_DIR/../gh-bin2"
echo '[{"databaseId":501,"status":"queued"},{"databaseId":502,"status":"queued"}]' > "$FAKE_GH_DIR/runs.json"
OUT="$(REAL_GH="$GH_BIN" GH_BIN="$W/gh-bin2" FAKE_GH_DIR="$FAKE_GH_DIR" FAKE_REMOTE="$REMOTE" \
  MQ_POLL_MS=10 MQ_TIMEOUT_MS=20000 MQ_NOCHECKS_MS=300 node "$TOOL" run --step 1 --pr 11 --root "$CLONE" 2>&1)"
CODE=$?
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "AC-2: the queue exits non-zero ($OUT)"
assert_contains "501" "$OUT" "AC-2: the stop line names run 501"
assert_contains "502" "$OUT" "AC-2: the stop line names run 502"
assert_equals "1" "$(recovery_commits)" "AC-2: the queue pushes one recovery commit and no more"

echo "=== REQ-001 AC-3: no runs listed keeps the old stop ==="
make_world noruns MERGEABLE
touch "$FAKE_GH_DIR/held"
MQ_NOCHECKS_MS=300 run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "AC-3: the queue exits non-zero ($OUT)"
assert_contains "no CI checks appeared on PR #11" "$OUT" "AC-3: the stop line keeps its text"
assert_equals "0" "$(recovery_commits)" "AC-3: the queue pushes no commit"

echo "=== REQ-002 AC-1: a completed passing run counts a pending check as passed ==="
make_world conclusion MERGEABLE
touch "$FAKE_GH_DIR/stuck"
echo '[{"databaseId":601,"status":"completed","conclusion":"success"}]' > "$FAKE_GH_DIR/runs.json"
MQ_NOCHECKS_MS=60000 MQ_PENDING_MS=200 run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "0" "$CODE" "REQ-002 AC-1: the queue exits 0 ($OUT)"
assert_contains "run conclusion" "$OUT" "REQ-002 AC-1: the queue names the conclusion read"

echo "=== REQ-002 AC-2: a run in progress keeps the queue waiting ==="
make_world inprogress MERGEABLE
touch "$FAKE_GH_DIR/stuck"
echo '[{"databaseId":601,"status":"in_progress","conclusion":""}]' > "$FAKE_GH_DIR/runs.json"
MQ_TIMEOUT_MS=1200 MQ_NOCHECKS_MS=60000 MQ_PENDING_MS=200 run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "REQ-002 AC-2: the queue exits non-zero ($OUT)"
assert_contains "timed out waiting for CI" "$OUT" "REQ-002 AC-2: the stop is the timeout"

echo "=== REQ-002 AC-3: a failed run never counts as passed ==="
make_world failedrun MERGEABLE
touch "$FAKE_GH_DIR/stuck"
echo '[{"databaseId":601,"status":"completed","conclusion":"failure"}]' > "$FAKE_GH_DIR/runs.json"
MQ_TIMEOUT_MS=1200 MQ_NOCHECKS_MS=60000 MQ_PENDING_MS=200 run_mq run --step 1 --pr 11 --root "$CLONE"
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "REQ-002 AC-3: the queue exits non-zero ($OUT)"
assert_equals "0" "$(printf '%s' "$OUT" | grep -c 'run conclusion' || true)" "REQ-002 AC-3: no conclusion read passes the check"

print_summary
