---
title: "Verification report - 0000751-ci-runs-langfuse-client-tests"
summary: "What the run started, and what it observed for each acceptance criterion."
---
# Verification report - 0000751-ci-runs-langfuse-client-tests

## What ran

- A parse of `.github/workflows/ravintio.yml` with Ruby YAML, which read the new job.
- The suites `test-0000751-req-001-ci-client-job.sh` and `test-0000751-req-002-require-switch.sh`.
- The client suite `test-0000643-req-007-rejected-upload.sh` against a copy of the pack with no `node_modules`.
- One full suite run in a clean clone of the final tree. The result was 605 feature suites and 19 regression suites passed, and 0 failed.

No check reports a missing program. This machine has no `actionlint` or `zizmor`, so the `workflow-lint` job in CI runs them.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 install, then tests | Read the parsed job steps | verified | The steps run the checkout, then `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`, then `bash src/ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh`. The suite sets `RAVINTIO_REQUIRE_LANGFUSE` and `EVAL_SCRIPTS`. |
| REQ-001 AC-2 no extra rights | Read the parsed job | verified | `permissions` holds `contents: read`. The checkout names a commit and sets `persist-credentials: false`. The job holds no `secrets.` text. |
| REQ-001 AC-3 CI runs the real tests | Read the job log of CI run 47610005079 | verified | The job installed 19 packages with `npm ci`, ran the client suite, and printed `Results: 25 passed, 0 failed`. The log holds no `SKIP` line. |
| REQ-002 AC-1 the switch fails a missing install | Ran the client suite on a pack copy with no packages and `RAVINTIO_REQUIRE_LANGFUSE=1` | verified | The suite printed `FAIL` with `the real client tests need npm ci` and ended with `7 passed, 1 failed`. |
| REQ-002 AC-2 no switch keeps the skip | Ran the same copy with no switch | verified | The suite printed the `SKIP` line and ended with `7 passed, 0 failed`. |

## Observation

The first full run failed `test-0000642-req-001-002-runner.sh`, because the workflow named the runner. The fix and its rerun passed. The build log holds the `Rework:` line.
