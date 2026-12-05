---
title: "Build Report - 0000738-reserve-ids-against-base"
summary: "Phases, agents, self-corrections, and governance for the run."
---
# Build Report - 0000738-reserve-ids-against-base

Run speed: standard.

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) | Parallel batches |
|-------|--------|------------|----------------------|------------------|
| P0 | 0 | primary | 2 | 0 |
| P1 | 0 | primary | 1 | 0 |
| P2 | 0 | primary | 69 | 0 |
| P3 | 2 | primary (sonnet) | 12 | 1 |
| P4 | 0 | primary | see the build log | 0 |

P1 and P2 ran in sequence. P1 planned one small script change. The P2 docs unit depended on the code unit, and both ran inline.

## Self-corrections

| Correction | Avoidable |
|------------|-----------|
| P2: a new rule bullet split an existing rule | Yes. The plan named no insertion point. |
| P3: the base read trusted repo config (High) | Yes. A hostile repo test in P2 would have shown it. |

## Suggestions

- P1: name hostile repo layouts when a script runs git in a caller's folder.
- P2: avoid two full suite runs at the same time.
- P3: run touched suites through the runner, so they get its environment.

## Rework after the archive

PR 311 conflicted after step 2 merged. The step merged the base and renumbered its ADR and entries. Avoidable: no, per ADR-0383.

## Postmortems

- `plan/postmortems/2026-12-05-base-read-trusted-repo-config.md`
- `plan/postmortems/2026-12-05-new-anchor-split-a-rule.md`
- `plan/postmortems/2026-12-05-sibling-step-took-the-same-ids.md`

## Inherited failures

- `test-0000037-req-008-non-array-hook-events.ps1` (filed as backlog 0000758)

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 380 (run 47468856984) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000738-reserve-ids-against-base-2026-12-05.md
