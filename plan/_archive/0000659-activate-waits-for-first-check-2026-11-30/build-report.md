# Build report - 0000659-activate-waits-for-first-check

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 52 |
| P3 Validate and Accept | 0 | primary | 1 |
| P4 Ship | 0 | primary | 0 |

P2 covers the full suite run in a clean clone, about 49 minutes. The baseline run took about 47 minutes and ran at the same time. P4 covers the PR and the CI wait of about 10 minutes, which the P4 block does not count.

## Parallelism

None used. The plan put units U1 and U2 in one batch. The agent ran them in sequence, because each is one small change.

## Self-corrections

None.

## Improvement suggestions

- P4: `gh pr checks --watch` exited on four early checks while the pipeline jobs were not listed. Backlog entry 0000688 files a wait for the pipeline run.

## Postmortems

Postmortems: none

Inherited failures: none

## Retrospective

Retrospective: plan/retrospectives/0000659-activate-waits-for-first-check-2026-11-30.md
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 613 (run 46344660700) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 2 | 0 |
