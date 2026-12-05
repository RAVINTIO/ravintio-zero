---
title: "Build Report - 0000744-runner-named-suites"
summary: "Agent counts, times, self-corrections, and governance of step 11."
---
# Build Report - 0000744-runner-named-suites

Run speed: standard.

## Phases

| Phase | Wall clock (minutes) | Model tier | Agents | Parallel batches |
|-------|----------------------|------------|--------|------------------|
| P0 Discovery | 2 | primary | 0 | 0 |
| P1 Plan | 1 | primary | 0 | 0 |
| P2 Implement | 61 | primary | 0 | 0 |
| P3 Validate and Accept | 48 | primary | 1 | 0 |
| P4 Ship | 0 | primary | 0 | 0 |

The P4 block closes before the PR, so its time leaves out the CI wait. P2 ran U1 and U2 in order and inline, although the plan put them in one batch. Each is a small change, and a subagent costs more than the change.

## Self-corrections

No check needed a self-correction cycle.

| Other correction | Avoidable |
|------------------|-----------|
| P0 wrote the run mode to the log but not to the run files | yes |
| A prose breach refused the P3 report commit, and the step restarted the suite run | yes, with the prose check before the run |

## Suggestions

- P0: write the run files in the same command as the log lines.
- P2: run the units of one batch as subagents when each takes more than a few minutes.
- P3: start the full run only after the report commit succeeds.

## Postmortems

- `plan/postmortems/2026-12-05-forced-doc-edit-conflicts-after-archive.md`

## Inherited failures

All 4 passed in the P2 and P3 runs. Backlog entry 0000791 records them.

- `test-0000040-req-002-003-ps1-shape-check.ps1`
- `test-0000151-req-004-prune-retired-hooks.ps1`
- `test-0000151-req-005-setup-write-error-line.ps1`
- `test-0000151-req-008-quiet-test-output.ps1`

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 426 (run 47510726563) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000744-runner-named-suites-2026-12-05.md
