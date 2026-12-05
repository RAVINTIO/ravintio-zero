# Build report - 0000742-plan-batch-guard-pin-rules

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 5 |
| P3 Validate and Accept | 1 | primary | 5 |
| P4 Ship | 0 | primary | 10 |

## Parallelism

- No phase ran units in parallel. P2 ran its two units inline.

## Self-corrections

- One. A doc edit failed its shape suite in P2. A scan cause for living doc edits can avoid it.

## Improvement suggestions

- P1: list the suites that check each living doc a unit edits. Backlog entry 0000781 files it.
- P3: the baseline run held P3 for about 30 minutes. Backlog entry 0000668 covers it.
- P4: `gate-write` blocked a Write to the step scratch folder. Backlog entry 0000669 covers the cause.

## Postmortems

- `plan/postmortems/2026-12-05-living-doc-edit-broke-its-shape-suite.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 423 (run 47488607501) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000742-plan-batch-guard-pin-rules-2026-12-05.md
