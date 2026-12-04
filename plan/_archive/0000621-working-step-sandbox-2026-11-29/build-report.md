# Build report - 0000621-working-step-sandbox

**Run speed:** standard

## Phases

| Phase | Wall clock (min) | Agents | Parallel batches |
|-------|------------------|--------|------------------|
| P0 Discovery | 2 | 0 | 0 |
| P1 Plan | 2 | 0 | 0 |
| P2 Implement | 15 | 0 | 0 |
| P3 Validate and Accept | 14 | 1 | 1 |
| P4 Ship | not recorded | 0 | 0 |

The P4 block holds a 1-minute `End` row that the agent filled before the PR, CI wait, and closing push. It understates the phase.

## Parallelism

- P3 ran the docs edit pass in a subagent while the agent wrote the security and verification reports.
- U1 to U5 ran inline, because each unit depends on the one before it.
- P0 and P1 ran no subagent. The units are small and sequential.

## Self-corrections

- Two. Both were avoidable.
- The first was the queue item `step-8-control-leak`. A new helper shared a stub path with the scheduler fixture, so a suite wrote a false `ready` file. A check in P2 that unsets the initiative variables would have caught it. Postmortem written.
- The second was CI shard 3. The new helper was missing from `KNOWN_NON_SUITES`. Running `RAVINTIO_PREFLIGHT_ONLY=1` in P2 would have caught it. Postmortem written.

## Improvement suggestions

- P1: turn each Test impact row into a unit or a checklist line, so a named risk gets an owner.
- P2: run `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh` after any new file under `tests/`.
- P3: the local full suite did not run on HEAD, per the chart's time-limit row. CI caught the one gap that a local run would have caught.
- P4: the build-log check wants a filled `End` before the PR in an initiative step. The report then shows 1 minute for a phase that took longer.

## Postmortems

- `plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md`
- `plan/postmortems/2026-11-29-new-helper-not-in-runner-list.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of initiative 0000613 fixes all three. The agent files no backlog entry for them.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-005) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 1 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 422 (run 46257468550) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 3 | 0 |
| docs | primary | 2 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000621-working-step-sandbox-2026-11-29.md
