# Build report - 0000635-commit-p3-reports

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 52 |
| P3 Validate and Accept | 1 | primary | 32 |
| P4 Ship | 0 | primary | 1 |

P4 covers the block on check 11, the fix, the PR, and a CI wait of about 8 minutes. The P4 block does not count that time.

## Parallelism

None used. The plan put units U-001 to U-003 in one batch. The agent ran them in sequence in one test command, because each is one small change.

## Self-corrections

None.

## Improvement suggestions

- P1: List inline units that share one test command as one unit. Backlog entry 0000681 covers it.

## Postmortems

- plan/postmortems/2026-11-29-inline-batch-shared-red-time.md

Inherited failures: none

## Retrospective

Retrospective: plan/retrospectives/0000635-commit-p3-reports-2026-11-30.md

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
