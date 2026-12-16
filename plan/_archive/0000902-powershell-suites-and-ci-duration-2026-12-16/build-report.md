# Build report - 0000902-powershell-suites-and-ci-duration

Run speed: standard.

## Suite runs

| Run | Result | Duration |
|-----|--------|----------|
| Baseline | 700 passed | 37 minutes |
| P2 | 703 passed | not recorded |
| P3 | 703 passed | 35 minutes |

## Phases

| Phase | Wall clock (minutes) | Model tier | Agents |
|-------|----------------------|------------|--------|
| P0 | 2 | primary | 0 |
| P1 | 1 | primary | 0 |
| P2 | 40 | primary | 0 |
| P3 | 40 | primary | 1 |
| P4 | 1 before the CI wait | primary | 0 |

## Parallelism

The baseline and P2 suite runs overlapped. The units ran in sequence, because each change is small.

## Self-corrections

One: a failed shard split left a Bash shard empty and green. A plan criterion for a failed split would have avoided it.

## Improvements

- P1: ask for a failure path when a change selects what a check runs (0000931).
- P3: run the docs edit pass before the P2 full run (0000932).

## Postmortems

`plan/postmortems/2026-12-16-shard-split-failure-passed.md`

## Inherited failures

Inherited failures: none.

Retrospective: plan/retrospectives/0000902-powershell-suites-and-ci-duration-2026-12-16.md

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 436 (run 49726977436) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| unclassified | unclassified | 0 | 1 |
