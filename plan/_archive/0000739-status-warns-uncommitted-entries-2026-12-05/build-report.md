---
title: "Build Report - 0000739-status-warns-uncommitted-entries"
summary: "Phases, agents, self-corrections, and governance for the run."
---
# Build Report - 0000739-status-warns-uncommitted-entries

Run speed: standard.

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) | Parallel batches |
|-------|--------|------------|----------------------|------------------|
| P0 | 0 | primary | 1 | 0 |
| P1 | 0 | primary | 1 | 0 |
| P2 | 8 | primary (sonnet) | 37 | 0 |
| P3 | 2 | primary (sonnet) | 14 | 1 |
| P4 | 0 | primary | 0 | 0 |

P2 ran in sequence, because each of its three units depended on the one before. P3 sent the security review and the docs edit pass in one batch.

## Self-corrections

| Correction | Avoidable |
|------------|-----------|
| P2: the docs unit passed the word limit of the process reference | Yes. A docs check before the edit shows the limit. |
| P2: a `Blocked:` line printed absolute paths | Yes. A case for the logging rule of REQ-002 shows it. |

## Suggestions

- P2: derive a test case from each `Input Validation` line of a requirement.
- P3: wait less on the baseline, as backlog 0000668 proposes.
- P4: none.

## Postmortems

- `plan/postmortems/2026-12-05-blocked-line-printed-absolute-paths.md`
- `plan/postmortems/2026-12-05-process-reference-over-word-limit.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 484 (run 47483079783) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 6 | 1 |
| content | inline | 1 | 0 |
| content | primary | 1 | 0 |
| test | primary | 2 | 0 |

Retrospective: plan/retrospectives/0000739-status-warns-uncommitted-entries-2026-12-05.md
