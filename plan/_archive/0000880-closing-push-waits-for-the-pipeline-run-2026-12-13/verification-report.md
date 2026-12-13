# Verification report - 0000880-closing-push-waits-for-the-pipeline-run

## What ran

- The new and pinned suites ran with `bash ravintio-zero/tests/{suite}` in the step worktree.
- The suites drive `merge-queue.mjs` and `initiative-run.mjs` against stub `gh` and stub `pipeline-wait.mjs` binaries.
- CI runs the full suite, as the chart decision row for the tool time limit allows.

## Per criterion

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 The rule names the refresh | Text check | verified | `test-0000880-req-001-002-closing-push-text.sh` exits 0 |
| REQ-001 AC-2 Item 7 keeps push nothing | Text check | verified | Same suite, exit 0 |
| REQ-001 AC-3 The ship step mirrors the rule | Text check | verified | Same suite, exit 0 |
| REQ-002 AC-1 The rule names the conflict exit | Text check | verified | Same suite, exit 0 |
| REQ-002 AC-2 Item 7 names the conflict exit | Text check | verified | Same suite, exit 0 |
| REQ-002 AC-3 The script keeps its exit | CLI | verified | `test-0000840-req-006-wait-exits-on-conflict.sh` exits 0 |
| REQ-003 AC-1 A finished run lets the queue merge | CLI with stub wait, exit 0 | verified | `test-0000880-req-003-queue-waits-for-the-run.sh` exits 0 |
| REQ-003 AC-2 A failed run stops the queue | CLI with stub wait, exit 1 | verified | Same suite, exit 0 |
| REQ-003 AC-3 A conflict stops the queue | CLI with stub wait, exit 2 | verified | Same suite, exit 0 |
| REQ-004 AC-1 A finished run queues the PR | CLI with stub wait, exit 0 | verified | `test-0000880-req-004-driver-waits-for-the-run.sh` exits 0 |
| REQ-004 AC-2 A failed or open run keeps the resume | CLI with stub wait, other exits | verified | Same suite, exit 0 |
| REQ-004 AC-3 A missing script keeps the resume | CLI with a missing binary | verified | Same suite, exit 0 |
| NFR-001 The driver wait lasts 60 seconds at most | Stub reads `PIPELINE_WAIT_SECONDS` | verified | Same suite, exit 0 |
| NFR-002 Arguments go as an array | Call-site read | verified | Both `spawnSync` calls pass an argument array |

## Regression

The 17 queue suites, `test-0000622-req-002-queue-green-archived-pr.sh`, and the five text pins all exit 0. That is 26 suites in total.

## Other checks

| Check | Result |
|-------|--------|
| `archetype-gates.mjs` | exit 0, no gates installed |
| `docs-check.mjs check` | exit 0, 410 files |
| `node --check` on both scripts | exit 0 |
| `diff -rq ravintio-zero src/ravintio-zero` | exit 0, the copies match |

## Not verifiable

A live GitHub run. The suites use stubs, and no real PR exists for this step until P4.
