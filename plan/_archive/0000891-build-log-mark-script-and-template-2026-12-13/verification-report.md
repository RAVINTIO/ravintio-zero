---
title: "Verification report - 0000891-build-log-mark-script-and-template"
summary: "Execution evidence for REQ-001 to REQ-005. Every run criterion is verified."
---
# Verification report - 0000891-build-log-mark-script-and-template

The agent ran `ravintio-zero/scripts/build-log-mark.mjs` against a scratch copy of `plan/current/build-log.md`. The check needs no server or container.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 to REQ-003, open and close | `test-0000891-req-001-003-mark-open-block.sh` | verified | 11 passed, 0 failed |
| REQ-003 AC-1, close fills the fields | `close P3` on the scratch log | verified | Exit 0. `End` set, `Wall clock` set, `Complete: P3` line added |
| REQ-003 AC-3, refusals | `close P3` twice, `close P4`, `close P9` | verified | Each repeat or bad call exits 2 and leaves the log unchanged |
| REQ-002, line break in free text | `tests-run` with a line break | verified | Exit 2, `the unit holds a line break` |
| REQ-004, REQ-005 template and skill text | `test-0000891-req-004-005-template-and-skill-text.sh` | verified | 6 passed, 0 failed |
| Related suites | `test-0000877-req-001-003-skill-references.sh`, `test-0000630-req-001-marker-inside-block.sh` | verified | 15 passed and 1 passed, 0 failed |
| REQ-003 AC-2, check accepts the closed block | `build-log-check.mjs` | verified | The check lists no P2 finding. P3 and P4 findings remain until close |

Full suite: not run locally. The chart decision leaves the full run to CI.
