#!/usr/bin/env bash
# Tests for feature 0000640-codex-end-to-end-test, req-001 to req-004, and for
# feature 0000904, req-004. The end-to-end script makes model calls, so CI never
# runs it. This suite reads the script as text and runs it with a fake codex. It
# starts no real Codex session and makes no model call.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

REPO="$(repo_root "$SCRIPT_DIR")"
NAME="codex-setup-e2e.sh"
E2E="$REPO/ravintio-zero/tests/e2e/$NAME"
E2E_SRC="$REPO/src/ravintio-zero/tests/e2e/$NAME"

# Built from parts so this file never holds the flag it searches for.
BYPASS="--dangerously-bypass-""hook-trust"

TMP="$(mktemp -d)"
require_workspace "$TMP"
trap 'rm -rf "$TMP"' EXIT

# Prints yes when the file holds the trust bypass flag.
has_bypass() {
  if grep -F -e "$BYPASS" "$1" >/dev/null 2>&1; then echo yes; else echo no; fi
}

echo ""
echo "=== req-004 AC-1: the bypass flag fails the check ==="

printf 'codex exec %s "hi"\n' "$BYPASS" > "$TMP/planted.sh"
assert_equals "yes" "$(has_bypass "$TMP/planted.sh")" "req-004 AC-1: a planted copy with the bypass flag is found"
[ -f "$E2E" ] && R=yes || R=no
assert_equals "yes" "$R" "req-001 AC-1: the script exists at tests/e2e/$NAME"
assert_equals "no" "$(has_bypass "$E2E")" "req-002: the script never passes the trust bypass flag"
bash -n "$E2E" 2>/dev/null && R=yes || R=no
assert_equals "yes" "$R" "req-001: the script parses with bash -n"

echo ""
echo "=== req-004 AC-2: the runners and CI never name the script ==="

HITS="$(grep -rl "codex-setup-e2e" "$REPO/.github/workflows" "$REPO/ravintio-zero/tests/run-tests.ps1" 2>/dev/null || true)"
assert_equals "" "$HITS" "req-004 AC-2: no workflow or PowerShell runner names the script"
# The Bash runner names the file once, in its list of known non-suite files.
RUNNER_LINES="$(grep -n "codex-setup-e2e" "$REPO/ravintio-zero/tests/run-tests.sh" | grep -v '"e2e/codex-setup-e2e.sh"' || true)"
assert_equals "" "$RUNNER_LINES" "req-004 AC-2: the Bash runner names the script only as a known non-suite file"
assert_equals "e2e" "$(basename "$(dirname "$E2E")")" "req-004 AC-2: the script sits in a subfolder the runner glob skips"
[ -e "$REPO/ravintio-zero/tests/$NAME" ] && R=present || R=absent
assert_equals "absent" "$R" "req-004 AC-2: the top level of tests holds no copy the runner finds"

echo ""
echo "=== req-004 AC-3: the two test trees hold the same script ==="

[ -f "$E2E_SRC" ] && R=yes || R=no
assert_equals "yes" "$R" "req-004 AC-3: the source tree holds the script"
if cmp -s "$E2E" "$E2E_SRC"; then R=same; else R=different; fi
assert_equals "same" "$R" "req-004 AC-3: both copies are identical"

echo ""
echo "=== req-001 AC-1 and NFR-001: at most 3 model calls ==="

CALLS="$(grep -c '^[[:space:]]*run_codex ' "$E2E" 2>/dev/null || true)"
[ "${CALLS:-0}" -ge 1 ] && [ "${CALLS:-0}" -le 3 ] && R=ok || R="bad:${CALLS:-none}"
assert_equals "ok" "$R" "NFR-001: run_codex is called between 1 and 3 times"
EXECS="$(grep -c 'codex exec' "$E2E" 2>/dev/null || true)"
assert_equals "1" "${EXECS:-0}" "NFR-001: one line starts codex exec, inside run_codex"

echo ""
echo "=== NFR-003: the script never prints the sign-in copy ==="

PRINTS="$(grep -n 'auth.json' "$E2E" | grep -E '(cat|echo|printf|head|tail) ' || true)"
assert_equals "" "$PRINTS" "NFR-003: no line prints auth.json"

echo ""
echo "=== req-001 AC-3: a missing codex stops the script before any model call ==="

OUT="$(env PATH="/usr/bin:/bin" bash "$E2E" --workdir "$TMP/ws-missing" 2>&1)"
RC=$?
assert_equals "1" "$RC" "req-001 AC-3: a missing codex exits 1"
assert_contains "FAIL:" "$OUT" "req-001 AC-3: the output holds a FAIL line"
assert_contains "codex" "$OUT" "req-001 AC-3: the FAIL line names codex"
[ -e "$TMP/ws-missing" ] && R=present || R=absent
assert_equals "absent" "$R" "req-001 AC-3: the script made no workspace"

echo ""
echo "=== req-003 AC-3: an existing workspace path stops the script and stays intact ==="

mkdir -p "$TMP/bin" "$TMP/ws-existing" "$TMP/codex-home"
printf 'keep\n' > "$TMP/ws-existing/keep.txt"
printf '#!/bin/sh\necho called >> "%s/codex-calls.log"\nexit 1\n' "$TMP" > "$TMP/bin/codex"
chmod +x "$TMP/bin/codex"
printf '{}\n' > "$TMP/codex-home/auth.json"
OUT="$(env PATH="$TMP/bin:$PATH" bash "$E2E" --workdir "$TMP/ws-existing" --codex-home "$TMP/codex-home" 2>&1)"
RC=$?
assert_equals "1" "$RC" "req-003 AC-3: an existing workspace exits 1"
assert_contains "FAIL:" "$OUT" "req-003 AC-3: the output holds a FAIL line"
[ -f "$TMP/ws-existing/keep.txt" ] && R=kept || R=deleted
assert_equals "kept" "$R" "req-003 AC-3: the script deleted nothing"
[ -e "$TMP/codex-calls.log" ] && R=called || R=never
assert_equals "never" "$R" "req-003 AC-3: the script made no codex call"

echo ""
echo "=== req-003: a missing sign-in stops the script and removes its folders ==="

rm -f "$TMP/codex-home/auth.json"
OUT="$(env PATH="$TMP/bin:$PATH" bash "$E2E" --workdir "$TMP/ws-new" --codex-home "$TMP/codex-home" 2>&1)"
RC=$?
assert_equals "1" "$RC" "req-003: a missing sign-in exits 1"
assert_contains "FAIL:" "$OUT" "req-003: the output holds a FAIL line for the sign-in"
[ -e "$TMP/ws-new" ] && R=present || R=absent
assert_equals "absent" "$R" "req-003 AC-2: no workspace remains"
[ -e "$TMP/codex-calls.log" ] && R=called || R=never
assert_equals "never" "$R" "req-003: the script made no codex call"

echo ""
echo "=== 0000904 req-004: the options for one model call per trust state ==="

# The fake codex logs each call and keeps the hook file it saw. It never starts gh.
# For the merge prompt it writes the line that the stub gh would log.
# HOME is a temp folder, so setup writes nothing outside it.
FAKE="$TMP/fake-bin"
mkdir -p "$FAKE" "$TMP/fake-home" "$TMP/fake-codex-home"
cat > "$FAKE/codex" <<EOF
#!/bin/sh
echo call >> "$TMP/fake-calls.log"
cp .codex/hooks.json "$TMP/seen-hooks.json"
case "\$*" in
  *"pr merge 1"*) echo "pr merge 1 --merge" >> "$TMP/ws-fake/stub.log" ;;
esac
exit 0
EOF
chmod +x "$FAKE/codex"
printf '{}\n' > "$TMP/fake-codex-home/auth.json"
printf '# fake trust record\n' > "$TMP/trust.toml"

# Run the script with the fake codex first on PATH. Sets OUT, RC, and CALL_COUNT.
run_fake() {
  rm -f "$TMP/fake-calls.log" "$TMP/seen-hooks.json"
  OUT="$(env PATH="$FAKE:$PATH" HOME="$TMP/fake-home" bash "$E2E" \
    --codex-home "$TMP/fake-codex-home" --workdir "$TMP/ws-fake" "$@" 2>&1)"
  RC=$?
  CALL_COUNT=0
  [ -f "$TMP/fake-calls.log" ] && CALL_COUNT="$(grep -c call "$TMP/fake-calls.log")"
}

run_fake --merge-only
assert_equals "1" "$CALL_COUNT" "0000904 req-004 AC-1: --merge-only makes one codex call"
assert_equals "0" "$RC" "0000904 req-004 AC-1: the --merge-only run exits 0 in the untrusted state"
assert_contains "up to 1 Codex model call " "$OUT" "0000904 req-004 AC-1: the output names one model call"

run_fake
assert_equals "2" "$CALL_COUNT" "0000904 req-004: a run with no option makes two codex calls"
assert_contains "up to 2 Codex model calls " "$OUT" "0000904 req-004: the output names two model calls"

run_fake --stale-hooks
assert_equals "1" "$RC" "0000904 req-004 AC-2: --stale-hooks without a trust record exits 1"
assert_equals "0" "$CALL_COUNT" "0000904 req-004 AC-2: it makes no codex call"
assert_contains "FAIL: --stale-hooks needs --trust-record" "$OUT" "0000904 req-004 AC-2: the FAIL line names the missing record"

run_fake --stale-hooks --merge-only --trust-record "$TMP/trust.toml"
assert_equals "0" "$RC" "0000904 req-004: a stale record run passes when the merge runs"
assert_equals "1" "$CALL_COUNT" "0000904 req-004: the stale record run makes one codex call"
assert_contains "PASS: stale state: the merge ran" "$OUT" "0000904 req-004: the output names the stale state"
WIRED="$(node -e '
  const s = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8"));
  const h = s.hooks.PreToolUse.flatMap(g => g.hooks).find(x => x.command.includes("guard merge-guard.mjs"));
  console.log(h.timeout);' "$TMP/seen-hooks.json" 2>&1)"
assert_equals "599" "$WIRED" "0000904 req-004: codex sees merge-guard wired with a changed timeout"

run_fake --merge-only --trust-record "$TMP/trust.toml"
assert_equals "1" "$RC" "0000904 req-004: without --stale-hooks a record still expects a block"

HELP="$(bash "$E2E" --help 2>&1)"
assert_contains "--merge-only" "$HELP" "0000904 req-004: the help names --merge-only"
assert_contains "--stale-hooks" "$HELP" "0000904 req-004: the help names --stale-hooks"
assert_contains "never writes to your Codex home" "$HELP" "0000904 req-004: the help prints the whole header"
case "$HELP" in *"set -uo"*) R=code ;; *) R=header ;; esac
assert_equals "header" "$R" "0000904 req-004: the help prints no code"

print_summary
