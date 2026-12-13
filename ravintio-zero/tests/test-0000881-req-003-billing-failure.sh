#!/usr/bin/env bash
# Tests for feature 0000881, REQ-003: the queue and the activate script name a GitHub Actions billing
# failure and quote the GitHub message. The fake gh answers the check-run API from files.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

TOOL="${MQ_TOOL:-$SCRIPT_DIR/../scripts/merge-queue.mjs}"
ACTIVATE="${INITIATIVE_ACTIVATE:-$SCRIPT_DIR/../scripts/initiative-activate.mjs}"
HELPER="$SCRIPT_DIR/../scripts/billing-failure.mjs"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset GH_BIN

MSG="The job was not started because recent account payments have failed or your spending limit needs to be increased. Check the Billing section in your settings"

echo "=== REQ-003 helper: the match and the quote ==="
OUT="$(node --input-type=module -e "
import { findBillingFailure } from '$HELPER';
console.log(findBillingFailure(process.argv[1]));
console.log('[' + findBillingFailure('Process completed with exit code 1.') + ']');
console.log(findBillingFailure('x' + String.fromCharCode(7) + process.argv[1] + 'y'.repeat(600)).length <= 300);
" "$MSG" 2>&1)"
assert_contains "recent account payments have failed" "$OUT" "helper: finds the billing sentence"
assert_contains "[]" "$OUT" "helper: another failure gives an empty string"
assert_contains "true" "$OUT" "helper: cuts the quote to 300 characters"

echo "=== REQ-003 AC-1: the queue names the failure ==="
write_queue_gh() {
  cat > "$1" <<'SHIM'
#!/usr/bin/env bash
D="$FAKE_GH_DIR"
echo "$*" >> "$D/calls.log"
if [ "$1" = "api" ]; then
  case "$2" in
    */commits/*/check-runs) echo '{"check_runs":[{"id":901,"conclusion":"failure"}]}' ;;
    */check-runs/901/annotations) cat "$D/annotations.json" ;;
    *) echo '[]' ;;
  esac
  exit 0
fi
[ "$1" = "pr" ] || exit 2
k="$3"
case "$2" in
  view)
    if [[ "$*" == *baseRefName* ]]; then
      printf '{"title":"%s","headRefName":"%s","baseRefName":"%s"}\n' "$(cat "$D/pr-$k.title")" "$(cat "$D/pr-$k.head")" "$(cat "$D/pr-$k.base")"
    else
      printf '{"headRefOid":"%s","mergeable":"MERGEABLE","mergeStateStatus":"CLEAN"}\n' "$(git --git-dir "$FAKE_REMOTE" rev-parse "refs/heads/$(cat "$D/pr-$k.head")")"
    fi ;;
  checks) echo '[{"name":"ci","bucket":"fail"}]'; exit 1 ;;
  *) exit 2 ;;
esac
SHIM
  chmod +x "$1"
}

queue_world() {
  W="$WORK/$1"; REMOTE="$W/remote.git"; CLONE="$W/clone"; FAKE_GH_DIR="$W/gh"
  mkdir -p "$FAKE_GH_DIR"
  git init -q --bare -b main "$REMOTE"
  git clone -q "$REMOTE" "$CLONE" 2>/dev/null
  BASE="initiative/0000360-backlog-sweep"; HEAD_BR="feat/0000401-first-thing"
  (
    cd "$CLONE" || exit 1
    git checkout -q -b "$BASE"
    mkdir -p docs ravintio-zero plan/current-initiative "plan/_archive/0000401-first-thing-2026-01-01"
    printf -- '---\nversion: "0.57.0"\n---\n# About\n' > docs/about.md
    printf 'id: demo\nversion: "0.57.0"\n' > product.yml
    printf 'id: demo\nversion: "0.57.0"\n' > ravintio-zero/component.yml
    printf '# Initiative: demo\n\n**Status:** active\n**Position:** 1\n\n## Steps\n\n| Step | Feature id | Title | Backlog entries | Bump | Version | Status |\n|------|------------|-------|-----------------|------|---------|--------|\n| 1 | 0000401-first-thing | First thing | 0000001 | minor | | pending |\n' > plan/current-initiative/initiative.md
    git add -A && git commit -q -m base && git push -q origin "$BASE"
    git checkout -q -b "$HEAD_BR"
    echo x > step-1.txt
    echo "build report" > "plan/_archive/0000401-first-thing-2026-01-01/build-report.md"
    git add -A && git commit -q -m "feat: step 1" && git push -q origin "$HEAD_BR"
    git checkout -q "$BASE"
  ) >/dev/null 2>&1
  write_queue_gh "$W/gh-bin"
  GH_BIN="$W/gh-bin"
  echo "0000401: First thing" > "$FAKE_GH_DIR/pr-11.title"
  echo "$HEAD_BR" > "$FAKE_GH_DIR/pr-11.head"
  echo "$BASE" > "$FAKE_GH_DIR/pr-11.base"
}

run_queue() {
  OUT="$(GH_BIN="$GH_BIN" FAKE_GH_DIR="$FAKE_GH_DIR" FAKE_REMOTE="$REMOTE" MQ_POLL_MS=10 MQ_TIMEOUT_MS=5000 \
    node "$TOOL" run --step 1 --pr 11 --root "$CLONE" 2>&1)"
  CODE=$?
}

queue_world billing
printf '[{"message":"%s"}]\n' "$MSG" > "$FAKE_GH_DIR/annotations.json"
run_queue
assert_equals "yes" "$([ "$CODE" -ne 0 ] && echo yes || echo no)" "AC-1: the queue exits non-zero ($OUT)"
assert_contains "CI failed on PR #11: ci" "$OUT" "AC-1: the stop keeps the failed check"
assert_contains "GitHub Actions billing failure" "$OUT" "AC-1: the stop names the billing failure"
assert_contains "recent account payments have failed" "$OUT" "AC-1: the stop quotes the GitHub message"

echo "=== REQ-003 AC-3: another failure has no billing text ==="
queue_world other
printf '[{"message":"Process completed with exit code 1."}]\n' > "$FAKE_GH_DIR/annotations.json"
run_queue
assert_contains "CI failed on PR #11: ci" "$OUT" "AC-3: the stop keeps the failed check"
assert_not_contains "billing" "$OUT" "AC-3: the stop has no billing text"

echo "=== REQ-003 AC-2: the activate script names the failure ==="
GHDIR="$WORK/agh"; mkdir -p "$GHDIR/bin"
cat > "$GHDIR/bin/gh" <<'GH'
#!/usr/bin/env bash
echo "$*" >> "$GH_LOG"
case "$1 $2" in
  "pr create") echo "https://example.test/o/r/pull/7" ;;
  "pr checks")
    case "$*" in
      *--json*) echo 1 ;;
      *--watch*) exit 1 ;;
    esac ;;
  "api repos/{owner}/{repo}/commits/"*) echo '{"check_runs":[{"id":902,"conclusion":"failure"}]}' ;;
  "api repos/{owner}/{repo}/check-runs/902/annotations") cat "$ANNOTATIONS" ;;
esac
exit 0
GH
chmod +x "$GHDIR/bin/gh"
ID="0000500-demo"
activate_world() {
  local d; d="$(mktemp -d "$WORK/a.XXXXXX")"
  git init -q --bare -b main "$d/origin.git"
  git init -q -b main "$d/work"
  mkdir -p "$d/work/plan/roadmap/$ID"
  printf -- '---\nstatus: "charted"\n---\n# Initiative\n\n**Branch:** initiative/%s\n**Status:** charted\n' "$ID" > "$d/work/plan/roadmap/$ID/initiative.md"
  (cd "$d/work" && git add -A && git commit -q -m init && git remote add origin "$d/origin.git" && git push -q origin main)
  echo "$d"
}
d="$(activate_world)"
printf '[{"message":"%s"}]\n' "$MSG" > "$GHDIR/billing.json"
OUT="$(cd "$d/work" && env GH_LOG="$d/gh.log" ANNOTATIONS="$GHDIR/billing.json" PATH="$GHDIR/bin:$PATH" RAVINTIO_ACTIVATE_CHECK_WAIT=2 node "$ACTIVATE" --yes 2>&1)"
CODE=$?
assert_equals "1" "$CODE" "AC-2: exits 1"
assert_contains "I-B Activate: Blocked: checks failed on PR #7" "$OUT" "AC-2: the Blocked line keeps its text"
assert_contains "GitHub Actions billing failure" "$OUT" "AC-2: the Blocked line names the billing failure"

print_summary
