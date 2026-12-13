#!/usr/bin/env bash
# 0000883 req-007: pipeline-wait.mjs reads the workflow file with lstat and floors the poll,
# and initiative-activate.mjs counts a dangling symlink as a workflow file.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/timeout.sh"

WAIT="$ZERO_DIR/scripts/pipeline-wait.mjs"
ACTIVATE="$ZERO_DIR/scripts/initiative-activate.mjs"
TMP_ROOT="$(mktemp -d -t ravintio_0000883_007_XXXXXX)"
require_workspace "$TMP_ROOT"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
export GIT_CEILING_DIRECTORIES="$TMP_ROOT"
unset GH_BIN PIPELINE_WAIT_SECONDS PIPELINE_WAIT_POLL

# A fake gh that logs each call. A run list shows one open run of HEAD.
FAKE_BIN="$TMP_ROOT/bin"
mkdir -p "$FAKE_BIN"
cat > "$FAKE_BIN/gh" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$GH_LOG"
case "$1 $2" in
  "pr create") echo "https://example.test/o/r/pull/7" ;;
  "pr checks") case "$*" in *--json*) echo 1 ;; esac ;;
  "run list")
    printf '[{"databaseId":1,"workflowName":"Demo Pipeline","headSha":"%s","status":"in_progress","conclusion":""}]\n' \
      "$(git rev-parse HEAD)" ;;
  "pr view") exit 1 ;;
esac
exit 0
GH
chmod +x "$FAKE_BIN/gh"

# new_work <name>: a repo on feat/demo with one commit.
new_work() {
  local d="$TMP_ROOT/$1"
  mkdir -p "$d"
  git init -q -b feat/demo "$d/work"
  git -C "$d/work" -c core.hooksPath=/dev/null -c commit.gpgsign=false commit -q --allow-empty -m init
  mkdir -p "$d/work/.github/workflows"
  echo "$d"
}

# wait_run <dir> <seconds> <poll>: sets OUT and CODE. The gh log is <dir>/gh.log.
wait_run() {
  OUT="$(cd "$1/work" && with_timeout 30 env GH_LOG="$1/gh.log" PATH="$FAKE_BIN:$PATH" \
    PIPELINE_WAIT_SECONDS="$2" PIPELINE_WAIT_POLL="$3" node "$WAIT" 2>&1)"
  CODE=$?
}
run_calls() { [ -f "$1/gh.log" ] && grep -c '^run list' "$1/gh.log" || echo 0; }

echo "=== AC-1: an unsafe workflow file fails ==="
D="$(new_work a)"
echo 'name: Demo Pipeline' > "$D/real.yml"
ln -s "$D/real.yml" "$D/work/.github/workflows/ravintio.yml"
wait_run "$D" 2 0.1
assert_equals "1" "$CODE" "AC-1: a symlink exits 1"
assert_contains "pipeline-wait: failed" "$OUT" "AC-1: a symlink prints failed"
assert_equals "0" "$(run_calls "$D")" "AC-1: a symlink reads no run list"
D="$(new_work b)"
{ echo 'name: Demo Pipeline'; head -c 70000 /dev/zero | tr '\0' '#'; echo; } > "$D/work/.github/workflows/ravintio.yml"
wait_run "$D" 2 0.1
assert_equals "1" "$CODE" "AC-1: a large file exits 1"
assert_contains "pipeline-wait: failed" "$OUT" "AC-1: a large file prints failed"
assert_equals "0" "$(run_calls "$D")" "AC-1: a large file reads no run list"

echo "=== AC-2: a dangling symlink still waits ==="
D="$TMP_ROOT/c"
mkdir -p "$D"
git init -q --bare -b main "$D/origin.git"
git init -q -b main "$D/work"
ID="0000500-demo"
mkdir -p "$D/work/plan/roadmap/$ID" "$D/work/.github/workflows"
printf -- '---\nstatus: "charted"\n---\n# Initiative\n\n**Branch:** initiative/%s\n**Status:** charted\n' "$ID" \
  > "$D/work/plan/roadmap/$ID/initiative.md"
ln -s "$D/missing.yml" "$D/work/.github/workflows/ravintio.yml"
(cd "$D/work" && git add -A && git commit -q -m init && git remote add origin "$D/origin.git" && git push -q origin main)
OUT="$(cd "$D/work" && env GH_LOG="$D/gh.log" PATH="$FAKE_BIN:$PATH" PIPELINE_WAIT_SECONDS=2 PIPELINE_WAIT_POLL=1 node "$ACTIVATE" --yes 2>&1)"
assert_contains "pipeline-wait: failed" "$OUT" "AC-2: the wait runs"
assert_equals "0" "$(grep -c '^pr merge' "$D/gh.log" || true)" "AC-2: nothing merges"

echo "=== AC-3: a tiny poll value gets the floor ==="
D="$(new_work d)"
echo 'name: Demo Pipeline' > "$D/work/.github/workflows/ravintio.yml"
wait_run "$D" 3 1e-9
CALLS="$(run_calls "$D")"
if [ "$CALLS" -le 4 ]; then
  assert_equals "ok" "ok" "AC-3: at most 4 run list calls in 3 seconds"
else
  assert_equals "at most 4" "$CALLS" "AC-3: at most 4 run list calls in 3 seconds"
fi
