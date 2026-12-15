#!/usr/bin/env bash
# Tests for feature 0000896, req-001 and req-002: each phase text names the pre-commit
# prose check, and the P0 start actions name the fenced Decision applied line.

set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS="$PACK/skills"
CHECK="$PACK/scripts/build-log-check.mjs"
PROSE="$PACK/scripts/prose-check.mjs"
TMP="$(mktemp -d "${RAVINTIO_STEP_TMP:-${TMPDIR:-/tmp}}/p0-text-XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

COMMAND='prose-check.mjs check --files {new records}'

echo ""
echo "=== req-001 AC-1: each of the five phase texts names the pre-commit prose check ==="
for f in \
  "ravintio-orchestrator/references/orchestrator-p0-start-actions.md" \
  "ravintio-plan/SKILL.md" \
  "ravintio-implement/SKILL.md" \
  "ravintio-validate-and-accept/SKILL.md" \
  "ravintio-ship/SKILL.md"; do
  assert_contains "$COMMAND" "$(cat "$SKILLS/$f")" "$f holds the pre-commit prose check"
done

echo ""
echo "=== req-001 AC-1: the sentence tells the phase to run the check before the commit ==="
assert_rule oa-plan-commit-cadence "Commit after every meaningful artifact write"
assert_contains "before you commit it" "$(cat "$SKILLS/ravintio-plan/SKILL.md")" "the plan text says before you commit it"

echo ""
echo "=== req-002 AC-1: the P0 start actions name the fenced line ==="
assert_rule p0-start-decisions "text fence" "25 words" "Decision applied (initiative chart):"
assert_rule p0-start-decisions "build-log-check.mjs" "prose check"

echo ""
echo "=== req-002 AC-2 and AC-3: a fenced line of 27 words passes check 9 and the prose check ==="
FORK="When the suite output holds a failure for a file that this step never touched we keep that failure out of the report and name the suite"
assert_equals "27" "$(echo "$FORK" | wc -w | tr -d ' ')" "the fork holds 27 words"

block() {
  printf '### P%s: %s\n\n| Field | Value |\n|-------|-------|\n| Start | `%s` |\n| End | `%s` |\n| Wall clock | `%s` |\n| Model tier | primary |\n\n' "$1" "$2" "$3" "$4" "$5"
  printf -- '- Complete: P%s (%s)\n\n' "$1" "$4"
}
# log <project> <p0 lines>: a clean log for feature 0000040-demo, plus the lines in P0.
log() {
  mkdir -p "$1/plan/current"
  {
    printf '# Build Log\n\n## Header\n\n| Field | Value |\n|-------|-------|\n| Feature ID | `0000040-demo` |\n\n## Phase Log\n\n'
    block 0 Discovery 2026-10-28T12:00:00Z 2026-10-28T12:03:00Z 3
    printf '%s\n\n' "$2"
    block 1 Plan 2026-10-28T12:03:00Z 2026-10-28T12:10:00Z 7
    block 2 Implement 2026-10-28T12:10:00Z 2026-10-28T12:30:00Z 20
    block 3 "Validate and Accept" 2026-10-28T12:30:00Z 2026-10-28T12:40:00Z 10
    block 4 Ship 2026-10-28T12:40:00Z 2026-10-28T12:45:00Z 5
    printf '## Summary\n\n| Metric | Value |\n|--------|-------|\n| Total wall clock | `45` |\n'
  } > "$1/plan/current/build-log.md"
  mkdir -p "$1/plan/current-initiative"
  cat > "$1/plan/current-initiative/initiative.md" <<CHART
# Initiative

**Concurrency:** 3

## Decisions

| Step | Fork | Pre-approved answer | Bump effect |
|------|------|---------------------|-------------|
| 9 | $FORK | Keep it | none |

## Steps

| Step | Feature id | Title | Backlog entries | Bump | Version | Status | Lane | After |
|------|------------|-------|-----------------|------|---------|--------|------|-------|
| 9 | 0000040-demo | Demo | 0000041 | minor |  | pending | a | |
CHART
}

P="$TMP/fenced"
log "$P" "$(printf '```text\nDecision applied (initiative chart): %s\n```' "$FORK")"
OUT="$(node "$CHECK" "$P/plan/current/build-log.md" 2>&1)"
assert_not_contains "Decisions:" "$OUT" "req-002 AC-2: check 9 reads the fenced line"
PROSE_OUT="$(node "$PROSE" check --root "$P" --files plan/current/build-log.md 2>&1)"
assert_not_contains "sentence-length" "$PROSE_OUT" "req-002 AC-3: the prose check skips the fenced line"

echo ""
echo "=== req-002: the same line outside a fence still fails the prose check ==="
P="$TMP/bare"
log "$P" "- Decision applied (initiative chart): $FORK"
PROSE_OUT="$(node "$PROSE" check --root "$P" --files plan/current/build-log.md 2>&1)"
assert_contains "sentence-length" "$PROSE_OUT" "the prose check still reports a bare 27-word line"

print_summary
