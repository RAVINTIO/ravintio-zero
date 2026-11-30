# Build report - 0000640-codex-end-to-end-test

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (min) |
|-------|--------|------|------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 50 |
| P3 Validate and Accept | 0 | primary | 88 |
| P4 Ship | 0 | primary | 1 |

P3 includes the wait at the human stop, from 06:40 to 07:33.

## Parallelism

None used. Both P2 units ran inline because each was one small change.

## Self-corrections

- One P2 rework. The runner flagged the script as an undiscovered suite. The agent renamed it. The plan could have avoided it by reading the runner's discovery rule.
- One ship rework. The PR conflicted with the initiative branch on id counters. The backlog id 0000695 and ADR ids 0372 and 0373 were already taken. The agent renumbered them to 0000699, 0375, and 0376.

## Suggestions

- P1: compare each new test file name with the `run-tests.sh` discovery rule.
- P4: reserve ids after the merge with the initiative branch, not before.

## Postmortems

- `plan/postmortems/2026-11-30-e2e-script-flagged-as-undiscovered-suite.md`
- `plan/postmortems/2026-11-30-p3-human-stop-resolved-by-skipping-the-run.md`

Inherited failures: none

## Open items

The human accepted four criteria as open. Backlog entry 0000699 tracks the real Codex run.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 374 (run 46379419051) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| docs | inline | 1 | 0 |
| test | primary | 1 | 0 |

Retrospective: plan/retrospectives/0000640-codex-end-to-end-test-2026-11-30.md
