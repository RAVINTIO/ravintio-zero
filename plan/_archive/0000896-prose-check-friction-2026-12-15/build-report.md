# Build report - 0000896-prose-check-friction

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 30 |
| P3 Validate and Accept | 1 | primary | 1 |
| P4 Ship | 0 | primary | 0 |

P2 held the wait for the baseline run, which started in P0. The step left the full local suite on the branch head to CI, and CI passed it.

## Suite run durations

- Baseline: 35 minutes, from 2026-12-15T19:18:56Z to about 19:53Z.
- P3: no local full run. CI ran the strict pipeline for 9 minutes 40 seconds, which breaches the 420-second threshold.

## Parallelism

- No phase ran units in parallel. P2 held four inline units in sequence, and P3 used one subagent for the docs edit pass.

## Self-corrections

- Zero reworks of a requirement.
- One avoidable slip in P0: the `mktemp` folder sat under the worktree `.t/`. The agent moved the baseline output to `/tmp`.
- One avoidable slip in P2: four suites pin the plan skill at 213 lines. The agent moved its sentence onto the last line.
- One avoidable slip in P0: the P0 `End` time stayed blank until the build-log check found it.
- Two avoidable prose-check failures: a long sentence in the changelog and one in the retrospective.

## Improvement suggestions

- P0: write baseline output to a folder outside the worktree from the start (entry 0000923).
- P1: list the suites that pin a skill line count under `## Test impact`.
- P2: fill the P0 `End` row when the `Complete: P0` line lands.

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
| Longest CI run (seconds) | 580 (run 49633448492) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 3 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000896-prose-check-friction-2026-12-15.md
