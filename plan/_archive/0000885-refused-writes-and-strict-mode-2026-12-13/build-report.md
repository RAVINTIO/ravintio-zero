# Build report - 0000885-refused-writes-and-strict-mode

**Run speed:** standard

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 3 |
| P3 Validate and Accept | 1 | primary | 0 |
| P4 Ship | 0 | primary | not recorded past the PR step |

## Parallelism

- One subagent ran the docs edit pass in P3, while the agent verified the banner by running the hook.
- The units in P2 were small and shared test registration, so the agent built them inline.
- The baseline suite waited for a suite slot behind other steps and never started. The agent stopped it.

## Self-corrections

- `test-0000646-req-001-how-zero-works.sh` and `test-0000753-req-001-trace-process-reference.sh`: avoidable. The ship docs check forced an edit to `docs/how-zero-works.md`. The edit broke the one-sentence rule and the trace hash, and no step ran those suites before CI.

## Improvement suggestions

- P1: add a test impact cause for a living doc that a trace or shape suite pins (backlog entry 0000908).
- P3: the baseline run needs a free suite slot. A step that cannot get one in a few minutes could skip it and record `None.`, as this step did.

Inherited failures: none.

Postmortems: plan/postmortems/2026-12-13-ci-failed-on-how-zero-works-trace.md
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-003) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 491 (run 49113299517) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |
Retrospective: plan/retrospectives/0000885-refused-writes-and-strict-mode-2026-12-13.md
