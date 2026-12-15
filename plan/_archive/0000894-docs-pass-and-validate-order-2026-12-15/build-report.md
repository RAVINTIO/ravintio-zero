# Build report - 0000894-docs-pass-and-validate-order

**Run speed:** standard

## Phases

| Phase | Wall clock | Agents | Model tier | Notes |
|-------|-----------|--------|------------|-------|
| P0 Discovery | 2 min | 0 | primary | Baseline suite started first |
| P1 Plan | 3 min | 0 | primary | Consistency check clean |
| P2 Implement | 42 min | 0 | primary | Three inline units. The full suite took about 30 minutes. |
| P3 Validate and Accept | 36 min | 2 | primary | Docs pass and security review in parallel. A second full run followed. |
| P4 Ship | not recorded | 0 | primary | The CI wait follows the PR |

## Parallelism

- P3 ran the docs edit pass and the security review in parallel.
- P2 ran its three units one after another, as the plan states. Each unit was an inline content unit.

## Self-corrections

- 1. The security review found that `finalSummary` skipped its checks without a totals line. The P2 tests lacked the case, so the fix was not avoidable at P3 without that test.

## Improvement suggestions

- P2: the strict-mode ack write at the start of the session changed a tracked file and made the finished P2 run stale for reuse. Writing the ack before P2 starts the suite keeps the run reusable.
- P3: a plan prompt to test an absent marker in a new parser would catch the S-001 case earlier.

## Postmortems

- `plan/postmortems/2026-12-15-reuse-check-skipped-checks-without-a-totals-line.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-004) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 425 (run 49496941329) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000894-docs-pass-and-validate-order-2026-12-15.md
