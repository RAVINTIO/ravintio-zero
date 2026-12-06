#!/usr/bin/env bash
# 0000753 req-001 to req-003: each step of docs/how-zero-works.md traces to one rule anchor.
set -uo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"
PACK="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO="$(repo_root)"
HELPER="$SCRIPT_DIR/helpers/process-trace.mjs"
REAL_TRACE="$PACK/tests/fixtures/how-zero-works-trace.tsv"

WORK="$(mktemp -d "${TMPDIR:-/tmp}/trace-0000753.XXXXXX")"
require_workspace "$WORK"
trap 'rm -rf "$WORK"' EXIT
export TMPDIR="$WORK"

DOC="$WORK/doc.md"
FPACK="$WORK/pack"
TRACE="$WORK/trace.tsv"

# Runs the helper on the fixture world. Sets OUT and RC.
run() {
  OUT="$(node "$HELPER" "$1" --doc "$DOC" --trace "$TRACE" --pack "$FPACK" 2>&1)"
  RC=$?
}

# Builds a fresh good world: a doc with both lists, a pack with three anchors, and a trace.
build_world() {
  rm -rf "$FPACK"
  mkdir -p "$FPACK/skills/s" "$FPACK/standards" "$FPACK/templates"
  cat > "$DOC" <<'DOCEOF'
---
title: "Fixture"
---
# Fixture

## A feature run

1. The orchestrator starts P0.
2. The plan skill writes the plan.

## An initiative

1. The coordinator charts the steps.
2. The driver runs each step.
DOCEOF
  cat > "$FPACK/skills/s/SKILL.md" <<'EOF2'
# Skill

<!-- rule: start-p0 -->
The orchestrator starts
P0 on a brief.

## Next

- <!-- rule: write-plan --> The plan skill writes the plan.
  It also writes the scope.
<!-- rule: chart-steps -->
The coordinator charts the steps.
EOF2
  cat > "$FPACK/standards/st.md" <<'EOF2'
1. <!-- rule: run-steps --> The driver runs each step.
EOF2
  printf '# Tpl\n' > "$FPACK/templates/t.md"
  printf 'run\t1\tstart-p0\tx\tx\nrun\t2\twrite-plan\tx\tx\ninitiative\t1\tchart-steps\tx\tx\ninitiative\t2\trun-steps\tx\tx\n' > "$TRACE"
  run record
}

echo "=== REQ-002 AC-1: record then check passes on a good world ==="
build_world
assert_exit_zero "$RC" "record exits 0"
assert_equals "process-trace: recorded 4 rows" "$OUT" "record counts the rows"
run check
assert_exit_zero "$RC" "check exits 0"
assert_equals "process-trace: ok (4 steps)" "$OUT" "check counts the steps"

echo "=== REQ-002 AC-1: a missing anchor fails ==="
sed -i.bak 's/rule: start-p0/rule: other-id/' "$FPACK/skills/s/SKILL.md"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "run step 1: anchor start-p0 not found" "$OUT" "the line names the list, step, and anchor"
run record
assert_equals "1" "$RC" "record also exits 1"
assert_contains "run step 1: anchor start-p0 not found" "$OUT" "record names the missing anchor"

echo "=== REQ-002 AC-1: a duplicate anchor fails ==="
build_world
printf '<!-- rule: start-p0 -->\nA second copy.\n' > "$FPACK/templates/t.md"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "run step 1: anchor start-p0 found more than once" "$OUT" "the line names the anchor"
build_world
printf '\n<!-- rule: run-steps -->\nA copy in the same area.\n' >> "$FPACK/standards/st.md"
run check
assert_contains "initiative step 2: anchor run-steps found more than once" "$OUT" "two anchors in one file fail"

echo "=== REQ-002 AC-2: a changed rule fails ==="
build_world
sed -i.bak 's/on a brief/on any brief/' "$FPACK/skills/s/SKILL.md"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "run step 1: rule changed" "$OUT" "the line names the list and step"
run record
assert_exit_zero "$RC" "record exits 0"
run check
assert_exit_zero "$RC" "record restores a pass"

echo "=== REQ-002 AC-2: whitespace changes do not fail ==="
build_world
sed -i.bak 's/^P0 on a brief\./P0   on a brief./' "$FPACK/skills/s/SKILL.md"
run check
assert_exit_zero "$RC" "a spacing change passes"

echo "=== REQ-002 AC-2: a changed step fails ==="
build_world
sed -i.bak 's/The driver runs each step\./The driver runs every step./' "$DOC"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "initiative step 2: step changed" "$OUT" "the line names the list and step"
run record
run check
assert_exit_zero "$RC" "record restores a pass"

echo "=== REQ-002 AC-3: a step with no row fails ==="
build_world
grep -v "^run$(printf '\t')2$(printf '\t')" "$TRACE" > "$TRACE.new"; mv "$TRACE.new" "$TRACE"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "run step 2: not in the trace" "$OUT" "the line names the list and step"

echo "=== REQ-002 AC-3: a row with no step fails ==="
build_world
printf 'run\t9\tstart-p0\tx\tx\n' >> "$TRACE"
run check
assert_equals "1" "$RC" "check exits 1"
assert_equals "run step 9: trace row has no doc step" "$OUT" "the line names the list and step"

echo "=== REQ-002: bad usage exits 2 ==="
node "$HELPER" >/dev/null 2>&1
assert_equals "2" "$?" "no mode exits 2"
node "$HELPER" check --bogus x >/dev/null 2>&1
assert_equals "2" "$?" "an unknown flag exits 2"

echo "=== REQ-001 and REQ-003: the real doc ==="
OUT="$(node "$HELPER" check 2>&1)"
RC=$?
assert_exit_zero "$RC" "check passes on the real doc, pack, and trace"
assert_equals "process-trace: ok (59 steps)" "$OUT" "the trace covers 59 steps"
assert_equals "59" "$(grep -c . "$REAL_TRACE" 2>/dev/null)" "the trace holds 59 rows"

print_summary
