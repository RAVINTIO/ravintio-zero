# Build report - 0000644-governed-living-docs

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (min) |
|-------|--------|------|------------------|
| P0 Discovery | 0 | primary | 4 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 1 | primary | 65 |
| P3 Validate and Accept | 1 | primary | 3 |
| P4 Ship | 0 | primary | 0 |

## Parallelism

- No unit ran in parallel. The units ran inline, one after another.
- P2 used one review agent, and P3 used one docs edit agent.
- Departure: units U1 to U5 ran without the test-writer and implementer subagents (build log, P2 block).

## Self-corrections

None in P3. The P2 review led to 4 improvement lines.

## Suggestions

- P1: run a new check against the existing files before the plan sizes a rewrite.
- P2: run the code review before the full suite, so the suite runs once on the final code.

## Postmortems

Postmortems: none

Inherited failures: none

## Open items

- A branch can weaken its own manifest. Backlog entry 0000725.
- No live agent run followed the new skill text.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 496 (run 47282010918) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 0 |
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000644-governed-living-docs-2026-12-04.md
