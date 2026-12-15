# Build report - 0000888-plan-scan-causes-for-doc-readers-and-pins

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Parallel batches | Wall clock (minutes) |
|-------|--------|------------|------------------|----------------------|
| P0 Discovery | 0 | primary | 0 | 2 |
| P1 Plan | 0 | primary | 0 | 1 |
| P2 Implement | 0 | primary | 0 | 39 |
| P3 Validate and Accept | 1 | primary | 0 | 34 |
| P4 Ship | 0 | primary | 0 | 12 |

## Parallelism

- None used. Each phase held one inline unit or a sequence that depended on the step before. P3 ran one docs review subagent while the agent wrote the reports.

## Self-corrections

- None. No `Rework:` line appears in the build log.

## Improvement suggestions

- P3: the ack write that the strict-mode hook asked for at 15:34 changed a tracked file outside `plan/current/`. `suite-reuse.mjs check` then refused the P2 suite run, so P3 ran the suite again for about 34 minutes. Backlog entry 0000916 covers this.
- P4: the strict pipeline run took 687 seconds, above the 420 second threshold. Backlog entry 0000672 covers the duration.

Postmortems: none
Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 687 (run 49587511255) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000888-plan-scan-causes-for-doc-readers-and-pins-2026-12-15.md
