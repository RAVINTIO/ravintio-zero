---
title: "Build report - 0000753-trace-process-reference"
summary: "Phase times, agents, parallelism, and self-corrections for step 20."
---
# Build report - 0000753-trace-process-reference

**Run speed:** standard

## Phases

| Phase | Wall clock (minutes) | Agents | Model tier |
|-------|----------------------|--------|------------|
| P0 Discovery | 3 | 0 | primary |
| P1 Plan | 4 | 2 | primary and cheaper |
| P2 Implement | 99 | 3 | primary and cheaper |
| P3 Validate and Accept | 1 | 0 | primary |
| P4 Ship | 11 | 0 | primary |

## Parallelism

- P1 ran two research units in parallel. P2 ran three units in one batch.
- P2 spent about 70 minutes on two full suite runs of about 35 minutes each, and the second one followed a self-correction.

## Self-corrections

- One rework in P2. The anchor `rm-delivery-retro` cut a rule that two suites read. It was avoidable with a grep for `assert_rule` on the enclosing rule. Entry 0000849 files that scan cause.
- One log rework at P4. Three parallel units shared one RED time. It was avoidable if the dispatcher logged each unit at its own time. Entry 0000850 files that rule.

## Improvement suggestions

- P1: add the enclosing-rule grep to the anchor edit cause (entry 0000849).
- P2: log each unit of a parallel batch at its own time (entry 0000850).

Postmortems: `plan/postmortems/2026-12-06-new-anchor-split-an-existing-rule.md` and `plan/postmortems/2026-12-06-parallel-units-shared-one-red-time.md`.

Inherited failures: none.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 459 (run 47666855532) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| docs | inline | 2 | 0 |
| unclassified | unclassified | 1 | 0 |

Retrospective: plan/retrospectives/0000753-trace-process-reference-2026-12-06.md
