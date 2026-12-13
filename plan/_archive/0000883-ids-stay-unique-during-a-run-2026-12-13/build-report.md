# Build report - 0000883 ids stay unique during a run

**Run speed:** standard

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|------------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 547 |
| P3 Validate and Accept | 0 | primary | 1 |
| P4 Ship | 0 | primary | not recorded |

## Parallelism

None. One agent built the ten units inline, in the order of the concurrency plan. Most units shared script files.

## Self-corrections

None.

## Suggestions

- P2: run the three independent units (u-collisions, u-wait-activate, u-queue-base) in parallel subagents. They ran in sequence.

Postmortems: none

Inherited failures: none

## Workflow governance

Breaches: 0. Rework loops, `Blocked:` stops, design changes, and gate corrections are all 0. The longest CI run took 420 seconds, which is at the threshold of 420.

Retrospective: plan/retrospectives/0000883-ids-stay-unique-during-a-run-2026-12-13.md
