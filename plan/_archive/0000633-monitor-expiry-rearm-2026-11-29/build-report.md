# Build report - 0000633-monitor-expiry-rearm

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 33 |
| P3 Validate and Accept | 1 | primary | 1 |
| P4 Ship | 0 | primary | 9 |

## Parallelism

P3 ran the docs edit agent while the agent wrote the P3 reports. Every other phase ran inline, because each unit was one small change.

## Self-corrections

None.

## Suggestions

- P2: the baseline suite held the phase for about 35 minutes. Step 21 of the initiative adds a named fast baseline command.
- P4: Windows shard 2 set the CI duration. Backlog entry 0000679 covers a rebalance.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

These fail on the base commit. Step 12 of the initiative fixes them.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 430 (run 46304301728) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| unclassified | unclassified | 1 | 0 |

Retrospective: plan/retrospectives/0000633-monitor-expiry-rearm-2026-11-29.md
