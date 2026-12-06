#!/usr/bin/env bash
# Tests for feature 0000748 REQ-003: initiative-activate.mjs runs the pipeline wait before it merges.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPT="${INITIATIVE_ACTIVATE:-$SCRIPT_DIR/../scripts/initiative-activate.mjs}"

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset GH_BIN

ID="0000500-demo"

# Fake gh: one check is listed and the watch passes. `run list` reports one pipeline run for HEAD
# with the conclusion in FAKE_CONCLUSION.
FAKE_BIN="$TMP_ROOT/bin"
mkdir -p "$FAKE_BIN"
cat > "$FAKE_BIN/gh" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$GH_LOG"
case "$1 $2" in
  "pr create") echo "https://example.test/o/r/pull/7" ;;
  "pr checks") case "$*" in *--json*) echo 1 ;; esac ;;
  "run list")
    printf '[{"databaseId":1,"workflowName":"Demo Pipeline","headSha":"%s","status":"completed","conclusion":"%s"}]\n' \
      "$(git rev-parse HEAD)" "${FAKE_CONCLUSION:-success}" ;;
esac
exit 0
GH
chmod +x "$FAKE_BIN/gh"

# new_repo WITH_WORKFLOW
new_repo() {
  local d; d="$(mktemp -d "$TMP_ROOT/r.XXXXXX")"
  git init -q --bare -b main "$d/origin.git"
  git init -q -b main "$d/work"
  mkdir -p "$d/work/plan/roadmap/$ID"
  printf -- '---\nstatus: "charted"\n---\n# Initiative\n\n**Branch:** initiative/%s\n**Status:** charted\n' "$ID" \
    > "$d/work/plan/roadmap/$ID/initiative.md"
  if [ "$1" = "yes" ]; then
    mkdir -p "$d/work/.github/workflows"
    echo 'name: Demo Pipeline' > "$d/work/.github/workflows/ravintio.yml"
  fi
  (cd "$d/work" && git add -A && git commit -q -m init && git remote add origin "$d/origin.git" && git push -q origin main)
  echo "$d"
}

# activate DIR [ENV...]: sets OUT and CODE.
activate() {
  local d="$1"; shift
  OUT="$(cd "$d/work" && env GH_LOG="$d/gh.log" PATH="$FAKE_BIN:$PATH" PIPELINE_WAIT_SECONDS=2 PIPELINE_WAIT_POLL=1 "$@" node "$SCRIPT" --yes 2>&1)"
  CODE=$?
}
count() { grep -c -- "$2" "$1/gh.log" || true; }

echo "=== REQ-003 AC-1: a failed wait blocks the merge ==="
d="$(new_repo yes)"
activate "$d" FAKE_CONCLUSION=failure
assert_equals "1" "$CODE" "REQ-003 AC-1: exits 1"
assert_contains "I-B Activate: Blocked: the pipeline run for PR #7" "$OUT" "REQ-003 AC-1: prints a Blocked line"
assert_equals "0" "$(count "$d" '^pr merge')" "REQ-003 AC-1: merges nothing"

echo "=== REQ-003 AC-2: a passing wait merges ==="
d="$(new_repo yes)"
activate "$d"
assert_equals "0" "$CODE" "REQ-003 AC-2: exits 0"
assert_contains "pipeline-wait: passed" "$OUT" "REQ-003 AC-2: prints the verdict"
assert_equals "1" "$(count "$d" '^pr merge')" "REQ-003 AC-2: merges"
assert_contains "run list --branch feat/$ID-activate" "$(cat "$d/gh.log")" "REQ-003 AC-2: reads the activation branch"

echo "=== REQ-003 AC-2: no pipeline workflow skips the wait ==="
d="$(new_repo no)"
activate "$d" FAKE_CONCLUSION=failure
assert_equals "0" "$CODE" "REQ-003 AC-2: exits 0 without a workflow"
assert_equals "0" "$(count "$d" '^run list')" "REQ-003 AC-2: reads no runs"
assert_equals "1" "$(count "$d" '^pr merge')" "REQ-003 AC-2: still merges"

print_summary
