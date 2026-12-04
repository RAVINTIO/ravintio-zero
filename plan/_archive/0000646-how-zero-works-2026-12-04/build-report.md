---
title: "Build report - 0000646-how-zero-works"
summary: "Assessment of step 32 from its build log."
status: "active"
version: "0.1.0"
---
# Build report - 0000646-how-zero-works

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock in minutes |
|-------|--------|------------|-----------------------|
| P0 Discovery | 0 | primary | 0 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 1 | primary and cheaper | 34 |
| P3 Validate and Accept | 1 | primary | 34 |
| P4 Ship | 0 | primary | 0 |

## Parallelism

No phase dispatched a parallel batch of subagents. The two P2 units ran in sequence, because the test had to fail first. The P1 artifacts were too small to split. The build log records two P2 batches and one P3 batch.

## Self-corrections

- REQ-001 had one rework after the review of the doc against its sources. A source read before the first draft would have avoided it.

## Improvement suggestions

- P2: read the flow sources before the first draft of a process doc.
- P3: reuse the P2 suite run when the head tree has not moved.
- P4: add the ADR row before the ship docs check.

## Postmortems

- `plan/postmortems/2026-12-04-process-reference-steps-without-source.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 446 (run 47295115364) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| test | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000646-how-zero-works-2026-12-04.md
