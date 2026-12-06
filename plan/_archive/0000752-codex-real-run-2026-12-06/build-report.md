---
title: "Build report - 0000752-codex-real-run"
summary: "Phase times, parallelism, and improvement notes for the Codex run record."
---
# Build report - 0000752-codex-real-run

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock |
|-------|--------|------|------------|
| P0 Discovery | 0 | primary | 361 minutes, which includes the wait for the human |
| P1 Plan | 0 | primary | 1 minute |
| P2 Implement | 0 | primary | 1 minute |
| P3 Validate and Accept | 0 | primary | 1 minute |
| P4 Ship | 0 | primary | 1 minute |

## Parallelism

None used. Both units were docs edits and the second cited the first.

## Self-corrections

None in P2 and P3. Two prose-check refusals at commit time were avoidable, because the agent drafted passive sentences.

## Improvements

- P0: a real-model check needs a cost limit in its backlog entry. Entry 0000844 covers the cost.
- P4: CI ran 529 seconds on the PR head.

## Postmortems

- `plan/postmortems/2026-12-06-codex-real-run-ended-at-usage-limit.md`

Inherited failures: not measured. The full suite ran in CI only, and CI passed.
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 529 (run 47653435168) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| docs | inline | 2 | 0 |

Retrospective: plan/retrospectives/0000752-codex-real-run-2026-12-06.md
