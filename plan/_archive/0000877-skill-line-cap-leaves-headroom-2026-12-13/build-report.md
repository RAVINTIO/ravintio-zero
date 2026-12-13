# Build report - 0000877-skill-line-cap-leaves-headroom

**Run speed:** standard

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 14 |
| P3 Validate and Accept | 0 | primary | 79 |
| P4 Ship | 0 | primary | not recorded past the PR step |

## Parallelism

- No subagent ran. The units were small and shared files, so the agent built them inline.
- The 25 minute clean-clone suite ran in the background while the reports were written.

## Self-corrections

- `test-0000753-req-001` and `regression/test-0000006-build-assessment.sh`: avoidable. The plan named neither suite. A scan of the trace fixture and the regression folder at plan time avoids both.

## Improvement suggestions

- P1: list the regression copy of each named suite and the process trace fixture in the test impact scan (backlog entry 0000906).
- P3: the full suite ran twice in clean clones, about 50 minutes. The P2 pass ran only affected suites, so a full P2 run would have found both failures earlier.

Inherited failures: none.

Postmortems: none
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 424 (run 49061332695) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | primary | 2 | 0 |
| docs | primary | 1 | 0 |
| test | primary | 1 | 0 |
Retrospective: plan/retrospectives/0000877-skill-line-cap-leaves-headroom-2026-12-13.md
