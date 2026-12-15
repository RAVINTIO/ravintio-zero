# Build Report - 0000890-plan-rules-for-guards-and-p3-runs

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|------------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 2 |
| P3 Validate and Accept | 1 | primary | 1 |
| P4 Ship | 0 | primary | 0 |

## Parallelism

Units U1 and U2 ran one after the other, because U2 follows the final rule text. The docs edit pass ran as one subagent while the agent wrote the P3 reports.

## Self-corrections

None. Prose-check findings on new text got fixes before the commit.

## Improvement suggestions

- P2: the plan named the triggered docs and not their word limits. U2 cut text in three passes. The backlog entry 0000922 files the change.
- P3: the baseline run takes about 33 minutes. The step used that time for P1 and P2, so no phase waited.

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
| Longest CI run (seconds) | 501 (run 49602477951) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |

Retrospective: plan/retrospectives/0000890-plan-rules-for-guards-and-p3-runs-2026-12-15.md
