# Build report - 0000880-closing-push-waits-for-the-pipeline-run

**Run speed:** standard

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 5 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 5 |
| P3 Validate and Accept | 1 | primary | 3 |
| P4 Ship | 0 | primary | not recorded past the PR step |

## Parallelism

- One subagent ran the docs edit pass. The four implement units ran inline in order, because each edited files that the next one read.

## Self-corrections

- `test-0000036-req-001-003-runner.sh`, `test-0000743-req-001-002-p2-checks.sh`, and `test-0000753-req-001-trace-process-reference.sh`: avoidable. P3 ran only touched and pinned suites. The runner pre-flight and the how-zero-works trace read a new helper and an edited doc, and the plan named neither.

## Improvement suggestions

- P1: add the runner pre-flight (`RAVINTIO_PREFLIGHT_ONLY=1`) and the process trace to the test impact scan when a unit adds a test helper or edits `docs/how-zero-works.md`. Entry 0000906 already covers the trace.
- P3: run `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh` before the PR. It takes seconds.

Inherited failures: none.

Postmortems: plan/postmortems/2026-12-13-ci-failed-on-unrun-pin-suites.md
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 421 (run 49109520102) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| unclassified | unclassified | 4 | 0 |
Retrospective: plan/retrospectives/0000880-closing-push-waits-for-the-pipeline-run-2026-12-13.md
