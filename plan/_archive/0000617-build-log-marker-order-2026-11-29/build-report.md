# Build report - 0000617-build-log-marker-order

**Run speed:** `standard`

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 4 |
| P3 Validate and Accept | 1 | primary | 20, of which 17 waited for a baseline run that did not finish |
| P4 Ship | 0 | primary | 0 as logged. The CI wait and the closing push ran after that. |

## Parallelism

- One subagent ran, for the P3 docs edit pass. It changed one sentence.
- The execution plan listed 3 batches. U-001 to U-003 edit one script, so they ran in order. U-004 shared no write target and ran inline.
- Every unit ran inline in the orchestrator context.

## Self-corrections

| Cause | Avoidable | Note |
|-------|-----------|------|
| The REQ-004 suite found the repo root with `$ZERO_DIR/..`, and CI runs the `src/` copy | Yes | A local run of the `src/` copy, or an assertion that the archived log was copied, would have found it. See the postmortem. |

## Suggestions

- P0: start the baseline run with a time limit. Four steps ran suites at once, and the local run did not finish in 29 minutes.
- P2: run the `src/ravintio-zero/tests` copy of each new suite before the first push, and assert that a copied fixture exists.
- P2: `build-log-mark.mjs` appends markers before `## Summary`, which puts them under the last phase block. The agent moved them into P2 by hand.

## Postmortems

- `plan/postmortems/2026-11-29-suite-repo-root-depth.md`

Inherited failures:

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-004) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 1 | 2 | ok |
| Longest CI run (seconds) | 337 (run 46248707896) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000617-build-log-marker-order-2026-11-29.md
