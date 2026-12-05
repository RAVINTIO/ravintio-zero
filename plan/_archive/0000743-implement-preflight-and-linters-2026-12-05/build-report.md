---
title: "Build Report - 0000743-implement-preflight-and-linters"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000743-implement-preflight-and-linters

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 89 |
| P3 Validate and Accept | 1 | sonnet | 72 |
| P4 Ship | 0 | primary | 0 when the log closed, before the pull request |

## Parallelism

P2 ran two inline units in order, because the flow doc describes the finished rules. The baseline run overlapped P0 to P2. The docs edit subagent ran alone.

## Self-corrections

| Correction | Avoidable | Cause |
|------------|-----------|-------|
| The docs edit pass split a flow doc item into two sentences | yes | The pass ends on the prose check alone |
| A base merge pushed the flow doc past its word limit | no | Parallel steps share one doc near its limit |
| A second base merge passed the skill line cap by one | yes | The unit added two lines when five were free, and parallel steps share the cap |

## Suggestions

- P2: start the full suite after the baseline ends, and use the wait for review work.
- P3: run the checks of each edited doc at the end of the docs edit pass.
- P4: merge the initiative branch and count the skill lines before the change record closes.

## Other events

- Two base merges renumbered the deferred plan skill entry, first to 0000781 and then to 0000786.
- `id-collisions.mjs` has no command, so the step called its exported function.
- The last full local run covered the head before the second base merge. CI run 47492609163 covered the final code.

## Postmortems

- `plan/postmortems/2026-12-05-flow-doc-item-failed-after-edits.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 3 (REQ-002) | 2 | breach |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 468 (run 47492609163) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: `plan/retrospectives/0000743-implement-preflight-and-linters-2026-12-05.md`
