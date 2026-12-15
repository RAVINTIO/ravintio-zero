# Build report - 0000887-plan-scan-causes-for-anchors-and-living-docs

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 4 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 39 |
| P3 Validate and Accept | 1 | primary | 34 |
| P4 Ship | 0 | primary | 16 |

P2 and P3 spent most of their time waiting for the full suite, about 40 minutes for each run.

## Parallelism

- P3 dispatched one subagent for the docs edit pass.
- No phase ran units in parallel. P2 held two inline units in sequence, and P1 wrote its artifacts inline.

## Self-corrections

- One. A prose-check failure on a new sentence in P2 needed a rewrite (avoidable: the sentence ran 31 words).
- One rework in P4: CI shard 4 failed `test-0000753` after the ship docs check forced an edit of `docs/how-zero-works.md`. A late doc edit broke a trace pin that no local run covered (avoidable by the open backlog entry 0000908).

## Improvement suggestions

- P1: add the manifest `update_when` triggers to the scan, so the plan lists `docs/how-zero-works.md` and its trace suites (0000908).
- P3: run the affected suites again after the ship docs check edits a doc (0000785).
- P2: start the baseline run with a redirect outside the repo, because `gate-write` blocks an in-repo redirect before a design exists.

## Postmortems

- `plan/postmortems/2026-12-15-ci-failed-on-how-zero-works-trace-again.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-006) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

## Retrospective

Retrospective: plan/retrospectives/0000887-plan-scan-causes-for-anchors-and-living-docs-2026-12-15.md
