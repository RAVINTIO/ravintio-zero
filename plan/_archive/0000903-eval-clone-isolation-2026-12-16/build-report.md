# Build report - 0000903-eval-clone-isolation

Run speed: standard.

## Suite runs

| Run | Result | Duration |
|-----|--------|----------|
| Baseline | 703 passed | 37 minutes |
| P2 | 704 passed | not recorded |
| P3 | 704 passed | 35 minutes |

## Phases

| Phase | Wall clock (minutes) | Model tier | Agents |
|-------|----------------------|------------|--------|
| P0 | 3 | primary | 0 |
| P1 | 1 | primary | 0 |
| P2 | 46 | primary | 0 |
| P3 | 38 | primary | 1 |
| P4 | 1 before the CI wait | primary | 0 |

## Parallelism

The baseline and P2 suite runs overlapped. The units ran in sequence, because the docs describe the script change.

## Self-corrections

Two, both in P2 and P3. A plan case that runs the real setup would have avoided the first. A signal list in the plan would have avoided the second.

## Improvements

- P1: name a run of each real script that a suite stubs (0000936).
- P1: name the signals for a detached child (0000937).

## Postmortems

`plan/postmortems/2026-12-16-stub-and-signal-gaps-in-the-eval-runner.md`

## Inherited failures

Inherited failures: none.

Retrospective: plan/retrospectives/0000903-eval-clone-isolation-2026-12-16.md

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 521 (run 49747769384) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 2 |
