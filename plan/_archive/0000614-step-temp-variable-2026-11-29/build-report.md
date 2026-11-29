# Build report - 0000614-step-temp-variable

Run speed: standard

## Phases

| Phase | Wall clock (minutes) | Agents | Model tier |
|-------|----------------------|--------|------------|
| P0 Discovery | 2 | 0 | primary |
| P1 Plan | 2 | 0 | primary |
| P2 Implement | 14 | 0 | primary |
| P3 Validate and Accept | 23 | 1 | primary |
| P4 Ship | not recorded | 0 | primary |

## Parallelism

None used. The four implement units share one tree and one build log, so the agent ran them inline. The docs edit pass ran as one subagent.

## Self-corrections

- REQ-001 test lacked the `DRIVER` variable. Avoidable.
- REQ-002 test assumed `mktemp -t` honours `TMPDIR` on macOS. Avoidable with a check of the platform call.
- CI shard 4 failed `test-0000151-req-013`. Avoidable if the plan scan listed the suite. Postmortem: `plan/postmortems/2026-11-29-driver-environment-pinned-again.md`.

## Improvement suggestions

- P1: add a test impact cause for the driver child environment. Filed as backlog entry 0000663.
- P3: the baseline run slows when four steps run at once. Start it with the other P0 work, as now, and expect a longer wait.

Postmortems: `plan/postmortems/2026-11-29-driver-environment-pinned-again.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000169-req-006-release-tag-ci-and-ship-flow.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

None of them failed in CI on the PR head. The agent offers no backlog entry, because step 12 fixes the first, third, and fourth. The second did not fail in CI.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 664 (run 46250165815) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 0 |
| content | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000614-step-temp-variable-2026-11-29.md
