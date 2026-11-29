# Build report - 0000618-cleanup-keeps-dirty-worktrees

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 1 |
| P3 Validate and Accept | 1 | primary | 31 |
| P4 Ship | 0 | primary | 11 |

## Parallelism

P3 ran the docs edit agent while the agent wrote the P3 reports. Every other phase ran inline, because each unit was one small change.

## Self-corrections

None.

## Suggestions

- P3: the baseline suite held the phase for about 30 minutes. A named fast baseline command would cut it. Step 21 of the initiative covers this.
- P4: the PR conflicted on `plan/backlog/index.md` after the pull-in regenerated it. One manual merge and `backlog-index.mjs` cleared it.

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
| Longest CI run (seconds) | 428 (run 46304472889) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000618-cleanup-keeps-dirty-worktrees-2026-11-29.md
