# Build report - 0000889-plan-rules-for-inputs-and-permissions

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 38 |
| P3 Validate and Accept | 1 | primary | 34 |
| P4 Ship | 0 | primary | 9 |

P2 and P3 spent most of their time on the full suite. Each run took about 25 to 35 minutes, and the baseline ran beside the P2 run.

## Parallelism

- P3 dispatched one subagent for the docs edit pass.
- No phase ran units in parallel. P2 held two inline units in sequence, and P1 wrote its artifacts inline.

## Self-corrections

- None that touched a requirement. Several prose-check failures on new sentences needed a rewrite before commit (avoidable: each sentence ran past the limit). A docs word limit forced a trim of `docs/architecture-overview.md` (avoidable: the plan could name the word limit).
- The agent's `; echo done` marker after the suite command made `suite-reuse.mjs` refuse the P2 output, so P3 reran the full suite (avoidable: the implement skill says to add no command after the clone command, and the baseline rule says to add one).

## Improvement suggestions

- P0: align the baseline rule and the implement rule on an end marker, so a P2 run stays reusable.
- P1: list the word limit of each living doc in the plan, because a doc near its limit forces a trim.
- P3: reuse a full run that matches `HEAD` and skip a second 35-minute run.

## Postmortems

Postmortems: none

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 443 (run 49480058793) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000889-plan-rules-for-inputs-and-permissions-2026-12-15.md
