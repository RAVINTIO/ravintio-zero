#!/usr/bin/env bash
# Tests for feature 0000840 REQ-006: pipeline-wait.mjs exits 2 on a conflicting PR.
# AC-1: a PR that reads CONFLICTING ends the wait within one poll.
# AC-2: UNKNOWN, MERGEABLE, a failed read, and no PR leave the wait as it was.
# AC-3: the ship skill says what the step does on exit 2.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/timeout.sh"

SCRIPT="${PIPELINE_WAIT:-$SCRIPT_DIR/../scripts/pipeline-wait.mjs}"

TMP_ROOT="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/wait-conflict.XXXXXX")"
require_workspace "$TMP_ROOT"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
export GIT_CEILING_DIRECTORIES="$TMP_ROOT"
unset GH_BIN PIPELINE_WAIT_SECONDS PIPELINE_WAIT_POLL

BRANCH="feat/demo"

# Fake gh. `run list` prints runs and exits runs.rc. `pr view` prints pr and exits pr.rc.
# Each call adds one line to calls.log.
FAKE_BIN="$TMP_ROOT/fake bin"
mkdir -p "$FAKE_BIN"
FAKE_GH="$FAKE_BIN/fake-gh"
cat > "$FAKE_GH" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$FAKE_DIR/calls.log"
case "$1" in
  run) f=runs ;;
  pr) f=pr ;;
  *) exit 1 ;;
esac
[ -f "$FAKE_DIR/$f" ] && cat "$FAKE_DIR/$f"
[ -f "$FAKE_DIR/$f.rc" ] && exit "$(cat "$FAKE_DIR/$f.rc")"
exit 0
GH
chmod +x "$FAKE_GH"

new_case() {
  local d
  d="$(mktemp -d "$TMP_ROOT/c.XXXXXX")"
  require_workspace "$d"
  mkdir -p "$d/fake"
  git init -q -b "$BRANCH" "$d/work"
  git -C "$d/work" -c core.hooksPath=/dev/null -c commit.gpgsign=false commit -q --allow-empty -m init
  echo "$d"
}
head_sha() { git -C "$1/work" rev-parse HEAD; }

# runs case status conclusion : one run of the head commit as the run list.
runs() {
  printf '[{"databaseId":1,"workflowName":"CI","headSha":"%s","status":"%s","conclusion":"%s"}]\n' \
    "$(head_sha "$1")" "$2" "$3" > "$1/fake/runs"
}
# pr_reads case mergeable : the PR read of PR 7.
pr_reads() { printf '{"number":7,"mergeable":"%s"}\n' "$2" > "$1/fake/pr"; }

wait_run() {
  local d="$1"; shift
  (cd "$d/work" && with_timeout 20 env FAKE_DIR="$d/fake" GH_BIN="$FAKE_GH" \
    PIPELINE_WAIT_SECONDS="${SECS:-3}" PIPELINE_WAIT_POLL="${POLL:-1}" node "$SCRIPT" "$@") > "$d/out" 2>&1
  echo $? > "$d/code"
}
code() { cat "$1/code"; }
out() { cat "$1/out"; }
last_line() { tail -n 1 "$1/out"; }
pr_calls() { grep -c '^pr ' "$1/fake/calls.log" 2>/dev/null || true; }

echo ""
echo "=== REQ-006 AC-1: a conflict exits within one poll ==="
d="$(new_case)"
runs "$d" in_progress ""
pr_reads "$d" CONFLICTING
start=$SECONDS
SECS=30 POLL=1 wait_run "$d"
elapsed=$((SECONDS - start))
assert_equals "2" "$(code "$d")" "REQ-006 AC-1: exits 2"
assert_equals "pipeline-wait: conflict: PR #7 conflicts with its base" "$(last_line "$d")" "REQ-006 AC-1: the line names the PR"
assert_equals "yes" "$([ "$elapsed" -le 3 ] && echo yes || echo "no (${elapsed}s)")" "REQ-006 AC-1: exits within one poll"
assert_contains "pr view $BRANCH --json number,mergeable" "$(cat "$d/fake/calls.log")" "REQ-006: reads the PR of the branch with gh pr view"

d="$(new_case)"
echo '[]' > "$d/fake/runs"
pr_reads "$d" CONFLICTING
SECS=30 wait_run "$d" --branch feat/other
assert_equals "2" "$(code "$d")" "REQ-006 AC-1: exits 2 with no run yet"
assert_contains "pr view feat/other --json number,mergeable" "$(cat "$d/fake/calls.log")" "REQ-006: --branch selects the PR"

d="$(new_case)"
runs "$d" completed failure
pr_reads "$d" CONFLICTING
SECS=30 wait_run "$d"
assert_equals "1" "$(code "$d")" "REQ-006: a failed run outranks a conflict"
assert_equals "0" "$(pr_calls "$d")" "REQ-006: reads no PR for a failed run"

echo ""
echo "=== REQ-006 AC-2: other states leave the wait as it is ==="
for state in UNKNOWN MERGEABLE; do
  d="$(new_case)"
  runs "$d" completed success
  pr_reads "$d" "$state"
  wait_run "$d"
  assert_equals "0" "$(code "$d")" "REQ-006 AC-2: $state with a finished success exits 0"
  assert_contains "pipeline-wait: passed" "$(last_line "$d")" "REQ-006 AC-2: $state prints passed"

  d="$(new_case)"
  runs "$d" in_progress ""
  pr_reads "$d" "$state"
  SECS=2 wait_run "$d"
  assert_equals "1" "$(code "$d")" "REQ-006 AC-2: $state with an open run times out"
  assert_contains "pipeline-wait: timed out" "$(last_line "$d")" "REQ-006 AC-2: $state prints timed out"
done

d="$(new_case)"
runs "$d" completed success
echo "no pull requests found" > "$d/fake/pr"
echo 1 > "$d/fake/pr.rc"
wait_run "$d"
assert_equals "0" "$(code "$d")" "REQ-006 AC-2: a failed PR read leaves a success at exit 0"

d="$(new_case)"
runs "$d" in_progress ""
echo "no pull requests found" > "$d/fake/pr"
echo 1 > "$d/fake/pr.rc"
SECS=2 wait_run "$d"
assert_equals "1" "$(code "$d")" "REQ-006 AC-2: a failed PR read keeps the wait going until the limit"
assert_equals "yes" "$([ "$(pr_calls "$d")" -ge 2 ] && echo yes || echo no)" "REQ-006: reads the PR again on each poll"

d="$(new_case)"
runs "$d" in_progress ""
echo 'not json' > "$d/fake/pr"
SECS=2 wait_run "$d"
assert_equals "1" "$(code "$d")" "REQ-006 AC-2: an unreadable PR value changes nothing"

d="$(new_case)"
runs "$d" in_progress ""
echo '{"number":"x;touch pwned","mergeable":"CONFLICTING"}' > "$d/fake/pr"
SECS=2 wait_run "$d"
assert_equals "1" "$(code "$d")" "REQ-006 AC-2: a PR number that is not a number changes nothing"

d="$(new_case)"
runs "$d" in_progress ""
pr_reads "$d" UNKNOWN
printf '#!/usr/bin/env bash\ncase "$1" in pr) exit 1 ;; esac\ncat "$FAKE_DIR/runs"\n' > "$d/fake/gh2"
chmod +x "$d/fake/gh2"
(cd "$d/work" && with_timeout 20 env FAKE_DIR="$d/fake" GH_BIN="$d/fake/gh2" PIPELINE_WAIT_SECONDS=2 PIPELINE_WAIT_POLL=1 node "$SCRIPT") > "$d/out" 2>&1
echo $? > "$d/code"
assert_equals "1" "$(code "$d")" "REQ-006 AC-2: a gh that fails on pr view still times out as before"

echo ""
echo "=== REQ-006 usage text ==="
header="$(grep '^//' "$SCRIPT" | sed 's/^\/\/ *//' | tr '\n' ' ')"
assert_contains "git cannot read the repo, or the PR conflicts with its base" "$header" "REQ-006: the usage header lists exit 2 for a conflict"

echo ""
echo "=== REQ-006 AC-3: the ship skill names the exit ==="
assert_rule rm-ship-initiative-ready "exits 2" "merges the initiative branch" "pushes" "runs the wait again"

print_summary
