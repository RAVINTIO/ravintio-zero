# Build report - 0000886-guard-advice-and-hook-false-positives

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 46 |
| P3 Validate and Accept | 0 | primary | 36 |
| P4 Ship | 0 | primary | 0 (the end time marks the PR step) |

## Parallelism

No subagent ran. Each unit was small and the units shared test registration and the helper, so one agent built them in order. The two background suite runs overlapped, the baseline and the full run.

## Self-corrections

| Cycle | What | Avoidable |
|-------|------|-----------|
| 1 | The P3 security review found that an ANSI-C quote hid a command substitution from the quote scanner. REQ-010 closed it. | Yes. The plan listed no quote form among the bypass forms. Backlog entry 0000921 files the plan rule. |

## Improvement suggestions

- P1: ask for quote forms in the bypass list when a guard change reads quotes (entry 0000921).
- P2: the strict banner fired on every task notification during the two long suite runs. The agent deferred the ack write so the saved run stayed reusable.

## Postmortems

- `plan/postmortems/2026-12-15-quote-skip-hid-a-substitution.md`

## Inherited failures

Inherited failures: none

## CI

The closing CI run took 512 seconds against a threshold of 420.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-005) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 512 (run 49563418560) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 2 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000886-guard-advice-and-hook-false-positives-2026-12-15.md
