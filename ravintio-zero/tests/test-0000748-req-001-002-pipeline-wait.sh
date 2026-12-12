#!/usr/bin/env bash
# Tests for feature 0000748 REQ-001 and REQ-002: pipeline-wait.mjs.
# REQ-001: the script passes only on a finished pipeline run for the head.
# REQ-002: the script never passes on a read or an input it cannot trust.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
source "$SCRIPT_DIR/helpers/timeout.sh"

SCRIPT="${PIPELINE_WAIT:-$SCRIPT_DIR/../scripts/pipeline-wait.mjs}"

TMP_ROOT="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/pipeline-wait.XXXXXX")"
require_workspace "$TMP_ROOT"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
# The temp folder can sit inside a worktree, so git must not search above it.
export GIT_CEILING_DIRECTORIES="$TMP_ROOT"
unset GH_BIN PIPELINE_WAIT_SECONDS PIPELINE_WAIT_POLL

BRANCH="feat/demo"
OTHER_SHA="0123456789012345678901234567890123456789"
PIPE="RAVINTIO Strict Pipeline"

# Fake gh. Call n prints resp.n, or resp when resp.n is absent. rc.n or rc sets the exit code.
# Each call adds one line to calls.log. args.last holds the last run call, one argument per line.
FAKE_BIN="$TMP_ROOT/fake bin"
mkdir -p "$FAKE_BIN"
FAKE_GH="$FAKE_BIN/fake-gh"
cat > "$FAKE_GH" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$FAKE_DIR/calls.log"
# A `pr view` read (0000840) fails here, so it changes no run read.
[ "$1" = pr ] && exit 1
printf '%s\n' "$@" > "$FAKE_DIR/args.last"
n=$(grep -c '^run ' "$FAKE_DIR/calls.log")
f="$FAKE_DIR/resp.$n"; [ -f "$f" ] || f="$FAKE_DIR/resp"
[ -f "$f" ] && cat "$f"
r="$FAKE_DIR/rc.$n"; [ -f "$r" ] || r="$FAKE_DIR/rc"
[ -f "$r" ] && exit "$(cat "$r")"
exit 0
GH
chmod +x "$FAKE_GH"

# A gh on PATH records any call that ignores GH_BIN, so no test reaches GitHub.
TRAP_BIN="$TMP_ROOT/trap"
mkdir -p "$TRAP_BIN"
cat > "$TRAP_BIN/gh" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$FAKE_DIR/path-gh.log"
exit 1
GH
chmod +x "$TRAP_BIN/gh"

# new_case prints a case folder that holds a git repo (work) with one commit, and a fake gh folder.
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

# run_json id workflow sha status conclusion : one run object. An empty conclusion stays "".
run_json() {
  printf '{"databaseId":%s,"workflowName":"%s","headSha":"%s","status":"%s","conclusion":"%s"}' "$1" "$2" "$3" "$4" "$5"
}
# list obj... : a JSON list of the arguments.
list() { local IFS=,; printf '[%s]\n' "$*"; }
# reply case file obj... : writes a list of runs as a fake gh response.
reply() { local d="$1" f="$2"; shift 2; list "$@" > "$d/fake/$f"; }

# workflow case line : writes the pipeline workflow file with the given top-level name line.
workflow() {
  mkdir -p "$1/work/.github/workflows"
  {
    [ -z "$2" ] || printf '%s\n' "$2"
    printf 'on: push\njobs:\n  build:\n    name: Build job\n    runs-on: ubuntu-latest\n    steps:\n      - name: A step\n        run: true\n'
  } > "$1/work/.github/workflows/ravintio.yml"
}

# wait_run case [args...] : output in <case>/out, exit code in <case>/code.
# SECS and POLL set the limit and the interval in seconds. GHB overrides the gh binary. CWD is a subfolder of work.
wait_run() {
  local d="$1"; shift
  (cd "$d/work/${CWD:-.}" && with_timeout 20 env FAKE_DIR="$d/fake" GH_BIN="${GHB:-$FAKE_GH}" PATH="$TRAP_BIN:$PATH" \
    PIPELINE_WAIT_SECONDS="${SECS:-0.3}" PIPELINE_WAIT_POLL="${POLL:-0.1}" node "$SCRIPT" "$@") > "$d/out" 2>&1
  echo $? > "$d/code"
}
code() { cat "$1/code"; }
out() { cat "$1/out"; }
last_line() { tail -n 1 "$1/out"; }
verdicts() { grep -cE '^pipeline-wait: (passed|failed|timed out)' "$1/out" 2>/dev/null || true; }
calls() { grep -c '^run ' "$1/fake/calls.log" 2>/dev/null || echo 0; }

# assert_verdict case code verdict label : the exit code, the final line, and one verdict line only.
assert_verdict() {
  assert_equals "$2" "$(code "$1")" "$4: exits $2"
  local last; last="$(last_line "$1")"
  assert_equals "pipeline-wait: $3" "${last:0:$((15 + ${#3}))}" "$4: the final line starts 'pipeline-wait: $3'"
  assert_equals "1" "$(verdicts "$1")" "$4: prints one verdict line"
}

# assert_never_passes case label : a non-zero exit and no passed line.
assert_never_passes() {
  if [ "$(code "$1")" != "0" ]; then
    assert_equals "block" "block" "$2: exits non-zero"
  else
    assert_equals "block" "pass" "$2: exits non-zero"
  fi
  assert_not_contains "pipeline-wait: passed" "$(out "$1")" "$2: prints no passed line"
}

# assert_usage case label : exit 2, no passed line, and no gh call.
assert_usage() {
  assert_equals "2" "$(code "$1")" "$2: exits 2"
  assert_equals "0" "$(calls "$1")" "$2: calls no gh"
  assert_not_contains "pipeline-wait: passed" "$(out "$1")" "$2: prints no passed line"
}

echo ""
echo "=== REQ-001 AC-1: a finished pipeline passes ==="
d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" "name: $PIPE"
reply "$d" resp "$(run_json 11 "$PIPE" "$s" completed success)" \
  "$(run_json 12 CodeQL "$s" completed skipped)" "$(run_json 13 Scorecard "$s" completed neutral)"
SECS=30 wait_run "$d"
assert_verdict "$d" 0 passed "REQ-001 AC-1 success, skipped, and neutral"
assert_equals "1" "$(calls "$d")" "REQ-001 AC-1: passes on the first read"
assert_equals "run list --branch $BRANCH --limit 100 --json databaseId,workflowName,headSha,status,conclusion" \
  "$(cat "$d/fake/calls.log" 2>/dev/null)" "REQ-001: calls gh run list with the current branch, limit 100, and the JSON fields"
assert_equals "no" "$([ -f "$d/fake/path-gh.log" ] && echo yes || echo no)" "REQ-002: GH_BIN overrides the gh binary"

d="$(new_case)"
reply "$d" resp "$(run_json 21 "$PIPE" "$OTHER_SHA" completed success)" \
  "$(run_json 22 CodeQL "$(head_sha "$d")" completed failure)"
workflow "$d" "name: $PIPE"
wait_run "$d" --sha "$OTHER_SHA" --branch feat/other
assert_verdict "$d" 0 passed "REQ-001 --sha and --branch select the runs"
assert_contains "run list --branch feat/other --limit 100" "$(cat "$d/fake/calls.log" 2>/dev/null)" "REQ-001: --branch overrides the current branch"

d="$(new_case)"; s="$(head_sha "$d")"
git -C "$d/work" checkout -q --detach
reply "$d" resp "$(run_json 23 CI "$s" completed success)"
wait_run "$d" --branch "$BRANCH"
assert_verdict "$d" 0 passed "REQ-001 --branch works on a detached HEAD"

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 24 CI "$s" completed success)" "$(run_json 25 Old "$OTHER_SHA" completed failure)"
wait_run "$d"
assert_verdict "$d" 0 passed "REQ-001 AC-1 no workflow file, one run, a failed run of another sha"

echo ""
echo "=== REQ-001: the workflow file name ==="
for line in "name: $PIPE" "name: \"$PIPE\"" "name: '$PIPE'"; do
  d="$(new_case)"; s="$(head_sha "$d")"
  workflow "$d" "$line"
  reply "$d" resp "$(run_json 31 "$PIPE" "$s" completed success)"
  wait_run "$d"
  assert_verdict "$d" 0 passed "REQ-001 workflow line [$line]"
done

d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" "name: \"$PIPE\""
reply "$d" resp "$(run_json 32 CodeQL "$s" completed success)" "$(run_json 33 "Build job" "$s" completed success)"
wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-001 AC-2 other checks without the pipeline run"

d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" "name: $PIPE"
mkdir -p "$d/work/sub"
reply "$d" resp "$(run_json 34 CodeQL "$s" completed success)"
CWD=sub wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-001 the repo workflow file counts from a subfolder"

d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" ""
reply "$d" resp "$(run_json 35 CodeQL "$s" completed success)"
wait_run "$d"
assert_never_passes "$d" "REQ-001 a workflow file with no top-level name"

d="$(new_case)"; s="$(head_sha "$d")"
mkdir -p "$d/work/.github/workflows/ravintio.yml"
reply "$d" resp "$(run_json 36 CodeQL "$s" completed success)"
wait_run "$d"
assert_never_passes "$d" "REQ-002 an unreadable workflow file"

echo ""
echo "=== REQ-001 AC-2: a missing or unfinished pipeline never passes ==="
d="$(new_case)"
echo '[]' > "$d/fake/resp"
SECS=2 POLL=1 wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-001 AC-2 an empty list"
n="$(calls "$d")"
assert_equals "yes" "$([ "$n" -ge 2 ] && [ "$n" -le 4 ] && echo yes || echo "no ($n calls)")" "REQ-001: polls at the interval until the limit"

d="$(new_case)"
workflow "$d" "name: $PIPE"
reply "$d" resp "$(run_json 41 "$PIPE" "$OTHER_SHA" completed success)"
wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-001 AC-2 only runs of another sha"

for status in queued in_progress waiting; do
  d="$(new_case)"; s="$(head_sha "$d")"
  workflow "$d" "name: $PIPE"
  reply "$d" resp "$(run_json 42 CodeQL "$s" completed success)" "$(run_json 43 "$PIPE" "$s" "$status" "")"
  wait_run "$d"
  assert_verdict "$d" 1 "timed out" "REQ-001 AC-2 a $status run"
done

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 44 CI "$s" completed success)" "$(run_json 45 CI "$s" in_progress "")"
wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-002 AC-3 an unfinished newer run hides an older success"

d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" "name: $PIPE"
echo '[]' > "$d/fake/resp.1"
reply "$d" resp.2 "$(run_json 46 "$PIPE" "$s" in_progress "")"
reply "$d" resp "$(run_json 46 "$PIPE" "$s" completed success)"
SECS=15 wait_run "$d"
assert_verdict "$d" 0 passed "REQ-001 AC-1 a late run that then finishes"
assert_equals "3" "$(calls "$d")" "REQ-001: reads until the run finishes"

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp.1 "$(run_json 47 CI "$s" in_progress "")"
reply "$d" resp "$(run_json 47 CI "$s" completed success)"
(cd "$d/work" && with_timeout 20 env -u PIPELINE_WAIT_SECONDS FAKE_DIR="$d/fake" GH_BIN="$FAKE_GH" PATH="$TRAP_BIN:$PATH" \
  PIPELINE_WAIT_POLL=0.1 node "$SCRIPT") > "$d/out" 2>&1
echo $? > "$d/code"
assert_verdict "$d" 0 passed "REQ-001 the default limit outlasts one poll"

echo ""
echo "=== REQ-001 AC-3: a failed run fails at once ==="
for conclusion in failure cancelled timed_out action_required startup_failure stale ""; do
  label="REQ-001 AC-3 conclusion [$conclusion]"
  d="$(new_case)"; s="$(head_sha "$d")"
  workflow "$d" "name: $PIPE"
  reply "$d" resp "$(run_json 51 "$PIPE" "$s" in_progress "")" "$(run_json 52 CodeQL "$s" completed "$conclusion")"
  SECS=15 wait_run "$d"
  assert_verdict "$d" 1 failed "$label"
  assert_contains "CodeQL" "$(last_line "$d")" "$label: names the workflow"
  assert_equals "1" "$(calls "$d")" "$label: fails on the first read"
done

echo ""
echo "=== REQ-001 input validation: the printed workflow name ==="
d="$(new_case)"; s="$(head_sha "$d")"
# JSON escapes: an escape character and a newline inside the name.
reply "$d" resp "$(run_json 61 'We;ird$(`id`)\u001b[31m Na_me-1.0\npipeline-wait: passed' "$s" completed failure)"
SECS=15 wait_run "$d"
assert_verdict "$d" 1 failed "REQ-001 a hostile workflow name"
assert_contains "Weirdid31m Na_me-1.0pipeline-wait passed" "$(last_line "$d")" "REQ-001: strips characters outside [A-Za-z0-9 ._-]"
assert_not_contains '$(' "$(out "$d")" "REQ-001: never prints the raw name"
assert_not_contains $'\033' "$(out "$d")" "REQ-001: prints no escape character"

d="$(new_case)"; s="$(head_sha "$d")"
long="$(printf 'q%.0s' {1..200})"
reply "$d" resp "$(run_json 62 "$long" "$s" completed failure)"
SECS=15 wait_run "$d"
assert_contains "${long:0:80}" "$(last_line "$d")" "REQ-001: prints 80 characters of a long name"
assert_not_contains "${long:0:81}" "$(out "$d")" "REQ-001: cuts a name at 80 characters"

echo ""
echo "=== REQ-002 AC-1: a bad read never passes ==="
d="$(new_case)"
GHB="$d/no-such-gh" wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-002 AC-1 gh is missing"
assert_equals "no" "$([ -f "$d/fake/path-gh.log" ] && echo yes || echo no)" "REQ-002 AC-1: a missing GH_BIN never falls back to gh on PATH"

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 71 CI "$s" completed success)"
echo 1 > "$d/fake/rc"
wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-002 AC-1 gh exits non-zero after a passing list"

bad_read() {
  local label="$1" body="$2" d
  d="$(new_case)"
  printf '%s' "${body//@SHA@/$(head_sha "$d")}" > "$d/fake/resp"
  wait_run "$d"
  assert_verdict "$d" 1 "timed out" "REQ-002 AC-1 $label"
}
bad_read "gh prints plain text" 'HTTP 502: Bad Gateway'
bad_read "gh prints nothing" ''
bad_read "gh prints a truncated list" '[{"databaseId":1,"workflowName":"CI","headSha":"@SHA@","status":"completed","conclusion":"success"}'
bad_read "gh prints a JSON object" '{"databaseId":1,"workflowName":"CI","headSha":"@SHA@","status":"completed","conclusion":"success"}'

d="$(new_case)"; s="$(head_sha "$d")"
printf '[null,%s]\n' "$(run_json 72 CI "$s" in_progress "")" > "$d/fake/resp"
wait_run "$d"
assert_never_passes "$d" "REQ-002 a list with a null entry and an unfinished run"

d="$(new_case)"; s="$(head_sha "$d")"
echo 'not json' > "$d/fake/resp.1"
reply "$d" resp.2 "$(run_json 73 CI "$s" completed success)"
echo 1 > "$d/fake/rc.2"
reply "$d" resp "$(run_json 73 CI "$s" completed success)"
SECS=15 wait_run "$d"
assert_verdict "$d" 0 passed "REQ-002 retries an unparsable read and a failed read"
assert_equals "3" "$(calls "$d")" "REQ-002: reads three times"

echo ""
echo "=== REQ-002 AC-2: bad input is a usage error ==="
d="$(new_case)"; wait_run "$d" --bogus
assert_usage "$d" "REQ-002 AC-2 an unknown flag"
d="$(new_case)"; wait_run "$d" stray
assert_usage "$d" "REQ-002 AC-2 an unknown argument"
s39="${OTHER_SHA:0:39}"
for bad in abc123 "$s39" "${OTHER_SHA}a" "${s39}g" ""; do
  d="$(new_case)"; wait_run "$d" --sha "$bad"
  assert_usage "$d" "REQ-002 AC-2 sha [$bad]"
done
d="$(new_case)"; wait_run "$d" --sha
assert_usage "$d" "REQ-002 AC-2 --sha with no value"
d="$(new_case)"; wait_run "$d" --branch
assert_usage "$d" "REQ-002 AC-2 --branch with no value"
d="$(new_case)"; wait_run "$d" --branch ""
assert_usage "$d" "REQ-002 AC-2 an empty branch"
d="$(new_case)"; git -C "$d/work" checkout -q --detach; wait_run "$d"
assert_usage "$d" "REQ-002 AC-2 no branch on a detached HEAD"

d="$(new_case)"; rm -rf "$d/work"; git init -q -b "$BRANCH" "$d/work"; wait_run "$d"
assert_usage "$d" "REQ-002 git cannot read HEAD in a repo with no commit"
d="$(new_case)"; rm -rf "$d/work"; mkdir "$d/work"; wait_run "$d"
assert_usage "$d" "REQ-002 git cannot read HEAD outside a repo"

d="$(new_case)"; echo '[]' > "$d/fake/resp"
wait_run "$d" --branch 'x;touch pwned'
assert_equals "x;touch pwned" "$(sed -n 4p "$d/fake/args.last" 2>/dev/null)" "REQ-002: passes the branch to gh as one argument"
assert_equals "no" "$([ -e "$d/work/pwned" ] && echo yes || echo no)" "REQ-002: no shell reads the branch"

echo ""
echo "=== REQ-002 AC-3: only the newest run of a workflow counts ==="
d="$(new_case)"; s="$(head_sha "$d")"
workflow "$d" "name: $PIPE"
reply "$d" resp "$(run_json 9 "$PIPE" "$s" completed cancelled)" "$(run_json 10 "$PIPE" "$s" completed success)"
wait_run "$d"
assert_verdict "$d" 0 passed "REQ-002 AC-3 an older cancelled run listed first"

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 10 CI "$s" completed success)" "$(run_json 9 CI "$s" completed cancelled)"
wait_run "$d"
assert_verdict "$d" 0 passed "REQ-002 AC-3 an older cancelled run listed last"

d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 10 CI "$s" completed failure)" "$(run_json 9 CI "$s" completed success)"
wait_run "$d"
assert_verdict "$d" 1 failed "REQ-002 AC-3 a newer failure beats an older success"

echo ""
echo "=== REQ-002: a list that cannot hold every run never passes ==="
# full_list case oldest-sha : 100 passing runs of the commit, except the oldest, which is of oldest-sha.
full_list() {
  local d="$1" s i runs
  s="$(head_sha "$d")"
  runs=("$(run_json 100 Old "$2" completed success)")
  for i in {101..199}; do runs+=("$(run_json "$i" CI "$s" completed success)"); done
  reply "$d" resp "${runs[@]}"
}
d="$(new_case)"; full_list "$d" "$(head_sha "$d")"
wait_run "$d"
assert_verdict "$d" 1 "timed out" "REQ-002 a full list that ends inside the runs of the commit"

d="$(new_case)"; full_list "$d" "$OTHER_SHA"
wait_run "$d"
assert_verdict "$d" 0 passed "REQ-002 a full list that reaches past the runs of the commit"

# gh gives an empty name to each workflow it cannot look up, so those runs are not one workflow.
d="$(new_case)"; s="$(head_sha "$d")"
reply "$d" resp "$(run_json 81 "" "$s" completed failure)" "$(run_json 82 "" "$s" completed success)"
wait_run "$d"
assert_verdict "$d" 1 failed "REQ-002 a newer unnamed run hides no failed unnamed run"

print_summary
