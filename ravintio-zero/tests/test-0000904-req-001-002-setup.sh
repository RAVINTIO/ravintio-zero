#!/usr/bin/env bash
# Tests for feature 0000904-codex-setup-in-a-fresh-project.
# req-001: the uncommitted pack message. req-002: setup text passes the prose check.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

ZERO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT
trap 'exit 1' INT TERM HUP

# A new repo that holds an untracked copy of the pack.
new_workspace() {
  local ws
  ws=$(mktemp -d "$TMP/ws_XXXXXX")
  require_workspace "$ws"
  cp -r "$ZERO_DIR" "$ws/ravintio-zero"
  git init -q "$ws"
  git -C "$ws" config user.email test@example.com
  git -C "$ws" config user.name test
  git -C "$ws" config commit.gpgsign false
  printf '%s\n' "$ws"
}

# Runs setup with the given arguments. Output goes to $ws/../out-{name}.
run_setup() {
  local ws="$1"; shift
  (cd "$ws" && GIT_CEILING_DIRECTORIES="$TMP" bash ravintio-zero/setup.sh "$@" >"$ws.out" 2>&1)
}

check_fresh_pack() {
  local label="$1" ws="$2" rc="$3" out
  out="$(cat "$ws.out")"
  assert_equals "1" "$rc" "req-001 AC-1: $label exits 1 on a fresh pack copy"
  assert_equals "1" "$(grep -c 'git add .*git commit' "$ws.out")" "req-001 AC-1: $label prints one fix line"
  assert_not_contains "setup.sh" "$out" "req-001 AC-1: $label names no pack file"
  assert_not_contains "getting-started.md" "$out" "req-001 AC-1: $label prints no file list"
  assert_equals "" "$(git -C "$ws" status --porcelain --untracked-files=all | grep -v ' ravintio-')" \
    "req-001 AC-1: $label copies nothing"
}

echo "=== req-001 AC-1: a fresh pack copy ==="
ws=$(new_workspace)
run_setup "$ws" codex; rc=$?
check_fresh_pack "setup.sh" "$ws" "$rc"
assert_not_contains "ravintio-overrides" "$(cat "$ws.out")" "req-001: no overrides folder, none named"

ws=$(new_workspace)
mkdir -p "$ws/ravintio-overrides/instructions"
echo "rule" > "$ws/ravintio-overrides/instructions/custom-9.md"
run_setup "$ws" codex; rc=$?
assert_contains "git add ravintio-zero ravintio-overrides" "$(cat "$ws.out")" "req-001: the fix line names an existing overrides folder"
assert_not_contains "custom-9.md" "$(cat "$ws.out")" "req-001: the override file is not listed"

if command -v pwsh >/dev/null 2>&1; then
  ws=$(new_workspace)
  (cd "$ws" && GIT_CEILING_DIRECTORIES="$TMP" pwsh -NoProfile -File ravintio-zero/setup.ps1 codex >"$ws.out" 2>&1); rc=$?
  check_fresh_pack "setup.ps1" "$ws" "$rc"
else
  echo "  SKIP: req-001: pwsh is not installed, setup.ps1 not run"
fi

echo "=== req-001 AC-2: an edited pack ==="
ws=$(new_workspace)
commit_workspace_pack "$ws"
echo "edit" >> "$ws/ravintio-zero/getting-started.md"
run_setup "$ws" codex; rc=$?
assert_equals "1" "$rc" "req-001 AC-2: setup exits 1 on an edited pack"
assert_contains "ravintio-zero/getting-started.md" "$(cat "$ws.out")" "req-001 AC-2: setup names the edited file"

# The Markdown files that setup wrote, ignored ones included.
new_markdown() {
  git -C "$1" ls-files --others -- ':(exclude)ravintio-zero' | grep '\.md$'
}

for tool in codex claude-code; do
  echo "=== req-002 AC-1: prose check after setup $tool ==="
  ws=$(new_workspace)
  commit_workspace_pack "$ws"
  run_setup "$ws" "$tool"; rc=$?
  assert_equals "0" "$rc" "req-002: setup $tool exits 0"
  files=()
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    files+=("$f")
  done <<< "$(new_markdown "$ws")"
  assert_contains "plan/feature-structure.md" "${files[*]}" "req-002: the file list holds the setup output"
  out="$(cd "$ws" && node ravintio-zero/scripts/prose-check.mjs check --files "${files[@]}" 2>&1)"; rc=$?
  [ "$rc" -eq 0 ] || printf '%s\n' "$out"
  assert_equals "0" "$rc" "req-002 AC-1: the Markdown that setup $tool wrote passes the prose check"

  echo "=== req-002 AC-2: first commit after setup $tool ==="
  git -C "$ws" add . >/dev/null 2>&1
  out="$(cd "$ws" && GIT_CEILING_DIRECTORIES="$TMP" git commit -m "Add the setup output" 2>&1)"; rc=$?
  [ "$rc" -eq 0 ] || printf '%s\n' "$out"
  assert_equals "ravintio-zero/hooks" "$(git -C "$ws" config core.hooksPath)" "req-002 AC-2: the commit hooks are installed"
  assert_equals "0" "$rc" "req-002 AC-2: the commit hooks pass on the first commit"
done

if command -v pwsh >/dev/null 2>&1; then
  echo "=== req-002 AC-1: prose check after setup.ps1 codex ==="
  ws=$(new_workspace)
  commit_workspace_pack "$ws"
  (cd "$ws" && GIT_CEILING_DIRECTORIES="$TMP" pwsh -NoProfile -File ravintio-zero/setup.ps1 codex >"$ws.out" 2>&1); rc=$?
  assert_equals "0" "$rc" "req-002: setup.ps1 codex exits 0"
  files=()
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    files+=("$f")
  done <<< "$(new_markdown "$ws")"
  out="$(cd "$ws" && node ravintio-zero/scripts/prose-check.mjs check --files "${files[@]}" 2>&1)"; rc=$?
  [ "$rc" -eq 0 ] || printf '%s\n' "$out"
  assert_equals "0" "$rc" "req-002 AC-1: the Markdown that setup.ps1 wrote passes the prose check"
fi

echo "=== req-002: setup keeps a file that exists ==="
ws=$(new_workspace)
commit_workspace_pack "$ws"
mkdir -p "$ws/plan"
echo "mine" > "$ws/plan/feature-structure.md"
run_setup "$ws" codex
assert_equals "mine" "$(cat "$ws/plan/feature-structure.md")" "req-002: setup keeps an existing feature-structure.md"

print_summary
