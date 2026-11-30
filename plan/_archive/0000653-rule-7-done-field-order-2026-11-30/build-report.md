# Build report - 0000653-rule-7-done-field-order

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 2 |
| P3 Validate and Accept | 0 | primary | 121 |
| P4 Ship | 0 | primary | not recorded |

P3 covers the full suite run in a clean clone. It took about 99 minutes. The baseline run took about 28 minutes.

## Parallelism

None used. The plan put units U1, U2, and U3 in one batch. The agent ran them in sequence, because each is one small change.

## Self-corrections

None.

## Improvement suggestions

- P3: The build log holds no end time for a suite run. Backlog entry 0000685 files a `Suite run:` line.

## Postmortems

Postmortems: none

Inherited failures: none

## Retrospective

Retrospective: plan/retrospectives/0000653-rule-7-done-field-order-2026-11-30.md
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 349 (run 46336566378) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 2 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
