# Build report - 0000626-background-suite-timeout

**Run speed:** standard

## Phases

| Phase | Wall clock (min) | Agents | Parallel batches |
|-------|------------------|--------|------------------|
| P0 Discovery | 2 | 0 | 0 |
| P1 Plan | 1 | 0 | 0 |
| P2 Implement | 1 | 0 | 0 |
| P3 Validate and Accept | 35 | 1 | 1 |
| P4 Ship | 0 | 0 | 0 |

## Parallelism

P3 ran one fresh-context subagent for the docs edit pass. P2 ran three inline units. The plan put U-001 and U-002 in one batch. The agent ran them in one tree with no subagent, because each unit is one small edit.

## Self-corrections

None.

## Improvement suggestions

- P0: the baseline run took 39 minutes under load from parallel steps. A suite run on a quiet machine would take about 25.
- P2: `build-log-mark.mjs` wrote markers outside the phase block, so the agent moved them by hand. Entry 0000593 covers it.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the chart fixes these three, so the agent files no new backlog entry.

Retrospective: plan/retrospectives/0000626-background-suite-timeout-2026-11-29.md

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 709 (run 46248848789) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |
