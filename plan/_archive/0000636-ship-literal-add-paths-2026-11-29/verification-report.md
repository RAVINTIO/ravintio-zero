# Verification report - 0000636-ship-literal-add-paths

The agent started no service. The target is skill text, so each criterion rests on a rule read and a test run.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| AC-1: rule names literal paths and the guard | Read rule `shp-archive-git-add` in `ravintio-zero/skills/ravintio-ship/SKILL.md` and run `test-0000636-req-001-literal-add-paths.sh` | verified | The sub-bullet holds "literal", "shell variable", and `block-forced-add`. The suite passes 2 of 2. |
| AC-2: base text kept | The same suite, second assertion, plus `test-0000025-req-002-ship-agent-p7-git-add.sh` and `test-0000247-req-001-stage-by-path.sh` | verified | Both pins and the new suite exit 0. |
| AC-3: trees match | `diff` of the ship skill in `ravintio-zero/` and `src/ravintio-zero/`, and `test-0000493-req-004-handoff-text.sh` | verified | `diff` prints nothing. The suite exits 0. The new test file exists in both test trees. |

Guard behaviour: `test-0000317-req-002-block-forced-add.sh` passes 39 of 39 and covers the variable and literal forms. During P3 the live `block-forced-add` hook also blocked a Bash call that held a `git add` with a shell variable. The block message told the agent to write literal paths.

Not verifiable: none.
