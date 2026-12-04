# Build report - 0000657-retrospective-in-every-step

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 1 | primary | 4 |
| P2 Implement | 0 | primary | 51 |
| P3 Validate and Accept | 0 | primary | 31 |
| P4 Ship | 0 | primary | 15 |

P2 covers a baseline run and a full suite run that ran together. Each took about 55 and 48 minutes.

## Parallelism

One subagent wrote the P1 artifacts. The plan put units U1 and U2 in one batch, and the agent ran them in sequence, because each is one small change.

## Self-corrections

- One. The first RED markers shared one time, so the log merged U2 and U3 into one unit. It was avoidable if each unit had its own marker call.

## Improvement suggestions

- P4: Two base merges brought id collisions that the agent fixed by hand. Backlog entry 0000693 files a text change that names `id-collisions.mjs`.

## Postmortems

Postmortems: none

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 426 (run 46348622748) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 2 | 0 |
| docs | inline | 1 | 0 |

## Retrospective

Retrospective: plan/retrospectives/0000657-retrospective-in-every-step-2026-11-30.md
