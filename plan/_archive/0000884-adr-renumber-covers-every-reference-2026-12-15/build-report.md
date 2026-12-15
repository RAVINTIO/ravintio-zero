# Build report - 0000884-adr-renumber-covers-every-reference

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 41 |
| P3 Validate and Accept | 1 | primary | 35 |
| P4 Ship | 0 | primary | 1 |

P2 and P3 spent most of their time waiting for a full suite. The P2 run shared the machine with the baseline run and took 35 minutes. The P3 run took 34 minutes alone.

## Parallelism

- P3 dispatched one subagent for the docs edit pass.
- No phase ran units in parallel. P2 held two inline units in sequence, and P1 wrote its artifacts inline.

## Self-corrections

- Zero reworks of a requirement.
- One avoidable slip in P0: the agent wrote future times in the build log, then corrected them before the commit.
- One avoidable rerun in P3. The P2 suite output ended with an extra `done` line after the exit line. The ack commit also changed a file outside `plan/current/`. `suite-reuse.mjs` refused the output, so P3 ran the suite again (see open entry 0000916).
- One avoidable restart: the earlier session lost its build log, so this session started P0 again.

## Improvement suggestions

- P2: write the strict-mode ack before the P2 suite run, and end the run with the exit line as the last line (0000916).
- P0: read the clock before each build-log line.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000321-req-005-applied.sh` failed on the base commit, because backlog entry 0000919 had no row in `plan/backlog/index.md`. The step regenerated the index and the suite passes. The step needs no backlog entry for it.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 441 (run 49536312240) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

## Retrospective

Retrospective: plan/retrospectives/0000884-adr-renumber-covers-every-reference-2026-12-15.md
