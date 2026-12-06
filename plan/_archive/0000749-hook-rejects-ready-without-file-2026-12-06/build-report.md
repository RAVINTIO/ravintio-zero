---
title: "Build Report - 0000749-hook-rejects-ready-without-file"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000749-hook-rejects-ready-without-file

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 4 | sonnet | 21 |
| P3 Validate and Accept | 1 | sonnet | 27 |
| P4 Ship | 0 | primary | 2 when the log closed, before the CI wait |

## Parallelism

P2 ran its subagents in sequence, because each phase of the TDD loop reads the one before. The baseline run overlapped P0 to P3. The docs edit subagent ran alone.

## Self-corrections

Three `Rework:` lines name REQ-004. Each one widened the claim patterns after a later pass found a form that passed. All three were avoidable at P1, because the plan bypass list covered no text forms.

## Suggestions

- P1: list the text forms of a guard that matches free text. Backlog 0000805 files the rule.
- P2: let the test-writer cover marks, spacing, and case for a text guard.

## Other events

- `block-forced-add` refused two commands that passed a variable to `git add`. Neither command ran. The step used literal paths.
- The base merge conflicted on `plan/backlog/.next-id` and `plan/backlog/index.md`. `id-collisions.mjs` renumbered ADR-0389 and three backlog ids. The step fixed one line that the script left half renumbered.
- The step ran 90 affected suites locally and left the full suite to CI, per the chart.

## Postmortems

- `plan/postmortems/2026-12-06-ready-claim-text-forms.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 3 (REQ-004) | 2 | breach |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 561 (run 47602509536) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: plan/retrospectives/0000749-hook-rejects-ready-without-file-2026-12-06.md
