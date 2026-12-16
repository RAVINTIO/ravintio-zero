#!/usr/bin/env bash
# Tests for feature 0000899 REQ-003: activation moves old step logs, so the status script
# reports no stop from an older initiative.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPT="$SCRIPT_DIR/../scripts/initiative-activate.mjs"
STATUS="$SCRIPT_DIR/../scripts/initiative-status.mjs"

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

ID="0000500-demo"
FAKE_BIN="$TMP_ROOT/bin"
mkdir -p "$FAKE_BIN"
cat > "$FAKE_BIN/gh" <<'GH'
#!/usr/bin/env bash
case "$1 $2" in
  "pr create") echo "https://example.test/o/r/pull/7" ;;
  "pr checks") case "$*" in *--json*) echo 1 ;; esac ;;
esac
exit 0
GH
chmod +x "$FAKE_BIN/gh"

OLD="0000400-old-initiative-2026-01-01"
STOP="I-D Advance: Blocked: queue stopped on step 3. merge-queue: title mismatch."

new_repo() {
  local d; d="$(mktemp -d "$TMP_ROOT/r.XXXXXX")"
  git init -q --bare -b main "$d/origin.git"
  git init -q -b main "$d/work"
  mkdir -p "$d/work/plan/roadmap/$ID" "$d/work/plan/_archive/$OLD"
  printf -- '---\nstatus: "delivered"\n---\n' > "$d/work/plan/_archive/$OLD/initiative.md"
  cat > "$d/work/plan/roadmap/$ID/initiative.md" <<'MD'
---
title: "Initiative: 0000500 - demo"
status: "charted"
---
# Initiative: 0000500 - demo

**Branch:** initiative/0000500-demo
**Status:** charted
**Position:** 1

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status | Lane | After |
|------|------------|-------|-----------------|------|---------|--------|------|-------|
| 3 | 0000501-third | Third | 0000001 | minor | | pending | a | |
MD
  printf 'plan/.initiative-logs/\nplan/.initiative-runner.lock\n' > "$d/work/.gitignore"
  (cd "$d/work" && git add -A && git commit -q -m init && git remote add origin "$d/origin.git" && git push -q origin main)
  echo "$d"
}
old_log() { mkdir -p "$1/work/plan/.initiative-logs"; echo "$STOP" > "$1/work/plan/.initiative-logs/step-3.log"; }
activate() { (cd "$1/work" && PATH="$FAKE_BIN:$PATH" node "$SCRIPT" --yes > "$1/out" 2>&1); CODE=$?; }

echo "=== AC-1: old logs move ==="
d="$(new_repo)"; old_log "$d"; activate "$d"
assert_equals "0" "$CODE" "AC-1: activation exits 0"
assert_equals "$STOP" "$(cat "$d/work/plan/.initiative-logs/$OLD/step-3.log" 2>/dev/null)" "AC-1: the log moves to the old initiative folder"
assert_contains "no live stops" "$(node "$STATUS" --root "$d/work" 2>&1)" "AC-1: status reports no stop"

echo "=== AC-2: a driver lock keeps the logs ==="
d="$(new_repo)"; old_log "$d"; echo 1 > "$d/work/plan/.initiative-runner.lock"; activate "$d"
assert_equals "$STOP" "$(cat "$d/work/plan/.initiative-logs/step-3.log" 2>/dev/null)" "AC-2: the log stays"

echo "=== AC-3: a symlinked log folder ==="
d="$(new_repo)"; mkdir -p "$d/elsewhere" "$d/work/plan"; echo keep > "$d/elsewhere/step-3.log"
ln -s "$d/elsewhere" "$d/work/plan/.initiative-logs"
printf 'plan/.initiative-logs\n' >> "$d/work/.git/info/exclude"; activate "$d"
assert_equals "1" "$CODE" "AC-3: exits 1"
assert_contains "Blocked:" "$(cat "$d/out")" "AC-3: prints Blocked"
assert_equals "keep" "$(cat "$d/elsewhere/step-3.log" 2>/dev/null)" "AC-3: moves nothing"

print_summary
