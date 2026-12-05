---
title: "Build Report - 0000745-late-reply-test-marker"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000745-late-reply-test-marker

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 96 |
| P3 Validate and Accept | 1 | sonnet | 37 |
| P4 Ship | 0 | primary | 0 when the log closed, before the pull request |

## Parallelism

P2 ran two inline units in order, because the docs sentence describes the finished case. The baseline run overlapped P0 to P2. The load and removal checks ran during the baseline. The docs edit subagent ran alone.

## Self-corrections

None. The build log holds no `Rework:` line.

## Suggestions

- P3: run the docs edit pass before the P2 full suite, so P3 can reuse that run.

## Other events

- `gate-write` rejected a scratch verification script under `.t`. The step wrote no script.
- The PR conflicted on `plan/backlog/index.md` after step 13 merged. The step merged the initiative branch and rebuilt the index.
- The last full local run covered the head before that merge. CI run 47511202218 covered the merged code.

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
| Longest CI run (seconds) | 353 (run 47511202218) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| docs | inline | 1 | 0 |
| test | inline | 1 | 0 |

Retrospective: `plan/retrospectives/0000745-late-reply-test-marker-2026-12-05.md`
