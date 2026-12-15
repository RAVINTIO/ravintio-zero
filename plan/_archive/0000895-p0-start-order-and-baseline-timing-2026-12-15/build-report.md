# Build report - 0000895-p0-start-order-and-baseline-timing

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 5 |
| P3 Validate and Accept | 0 | primary | 26 |
| P4 Ship | 0 | primary | 1 |

P3 waited for the baseline run, which started in P0. The step left the full local suite on the branch head to CI.

## Suite run durations

- Baseline: 34 minutes, from 2026-12-15T18:00:50Z to about 18:35Z.
- P3: no local full run. CI ran the strict pipeline for 7 minutes 53 seconds, which breaches the 420-second threshold.

## Parallelism

- No phase ran units in parallel. P2 held four inline units in sequence, and P1 wrote its artifacts inline.

## Self-corrections

- Zero reworks of a requirement.
- One avoidable slip in P0: the first baseline launch wrote its output inside the worktree, and `gate-write` blocked it. The agent moved the output to `/tmp`.
- One avoidable slip in P2: the agent logged `GREEN: u4` before a suite passed, then deleted the line and logged it again after the fix.
- Two avoidable prose-check commit failures, fixed by shorter sentences and no passive voice.
- One avoidable ack write: the first ack held a timestamp, and strict mode asked for the session id.

## Improvement suggestions

- P0: write baseline output to a folder outside the worktree from the start. This step's own `p0-start-baseline` rule names the folder.
- P2: chain a `GREEN:` mark behind the suite result, so a failed suite never logs it.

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
| Longest CI run (seconds) | 473 (run 49617117816) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 3 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000895-p0-start-order-and-baseline-timing-2026-12-15.md
