---
title: "Build Report - 0000746-build-log-check-fixes"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000746-build-log-check-fixes

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 9 | sonnet | 96 |
| P3 Validate and Accept | 1 | sonnet | 3 |
| P4 Ship | 0 | primary | 0 when the log closed, before the pull request |

## Parallelism

P2 ran the three test writers in one batch. The other P2 dispatches ran in order, because they wrote one script. The living docs unit followed the finished script.

## Self-corrections

Self-corrections: none.

## Suggestions

- P2: name the TDD loop for one unit with several requirements.
- P3: keep scratch output out of shell redirects into the repo.
- P4: wait for the checks of a new head to register before the CI watch starts.

## Other events

- Hooks blocked four calls. The build log records each one.
- One `gate-write` block led the agent to run the unblocked checks without the redirect. The human can judge that reading at PR review.
- The first CI watch exited because the new head listed no check yet.

## Postmortems

Postmortems: none

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 441 (run 47508376898) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: `plan/retrospectives/0000746-build-log-check-fixes-2026-12-05.md`
