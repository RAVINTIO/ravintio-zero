---
title: "Build Report - 0000747-ship-order-and-suite-reuse"
summary: "Agent counts, times, self-corrections, and governance of step 14."
---
# Build Report - 0000747-ship-order-and-suite-reuse

Run speed: standard.

## Phases

| Phase | Wall clock (minutes) | Model tier | Agents | Parallel batches |
|-------|----------------------|------------|--------|------------------|
| P0 Discovery | 2 | primary | 0 | 0 |
| P1 Plan | 2 | primary | 0 | 0 |
| P2 Implement | 61 | primary | 4 | 0 |
| P3 Validate and Accept | 44 | primary | 2 | 1 |
| P4 Ship | 1 | primary | 0 | 0 |

P2 ran its three units in order, because the first two share the validate skill.

## Self-corrections

| Correction | Avoidable |
|------------|-----------|
| The new suite used a variable name that a guard reserves | yes, if the plan scan had named the guard |
| The reuse check refused every harness output | yes, with a captured sample in the requirement |
| The reuse check accepted three wrong runs | yes, with a list of the runs to refuse in the requirement |

## Suggestions

- P0: give the baseline command a stated output place outside the worktree.
- P1: capture a sample of each file that a host writes.
- P2: run the repo-wide guard suites before the full run.
- P3: run a new script on real input before the security review.

## Postmortems

- `plan/postmortems/2026-12-05-reuse-check-passed-tests-and-missed-real-output.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 3 (REQ-003) | 2 | breach |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 424 (run 47487953333) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 1 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: plan/retrospectives/0000747-ship-order-and-suite-reuse-2026-12-05.md
