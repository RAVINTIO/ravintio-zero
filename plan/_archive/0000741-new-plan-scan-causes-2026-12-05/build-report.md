# Build report - 0000741-new-plan-scan-causes

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 0 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 3 |
| P3 Validate and Accept | 1 | primary | 5 |
| P4 Ship | 0 | primary | 33 |

## Parallelism

- No phase ran units in parallel. P2 ran its two units inline.

## Self-corrections

- Two. Each one merged the initiative branch after a sibling merge put PR 314 in conflict on shared files. The step could not avoid them.

## Improvement suggestions

- P2: list each doc that a manifest `update_when` glob triggers. Backlog entry 0000774 files it.
- P3: the baseline run held P3 for about 30 minutes.
- P4: the restored build log fails the early completion check. Backlog entry 0000764 files it.

## Ship check findings

- `build-log-check.mjs` passed before the first archive. On the final archive it reports two `Early Complete` findings, for P2 and P4. Both come from sibling commits in the restored range, as entry 0000764 describes. The step changed no logged time.

## Postmortems

- `plan/postmortems/2026-12-05-archived-step-pr-conflicts-on-shared-files.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 2 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 501 (run 47475709058) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 2 |

Retrospective: plan/retrospectives/0000741-new-plan-scan-causes-2026-12-05.md
