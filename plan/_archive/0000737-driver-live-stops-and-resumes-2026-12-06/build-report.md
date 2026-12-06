---
title: "Build Report - 0000737-driver-live-stops-and-resumes"
summary: "Agent counts, times, self-corrections, and governance of step 4."
---
# Build Report - 0000737-driver-live-stops-and-resumes

Run speed: standard.

## Phases

| Phase | Wall clock (minutes) | Model tier | Agents | Parallel batches |
|-------|----------------------|------------|--------|------------------|
| P0 Discovery | 4 | primary | 0 | 0 |
| P1 Plan | 1 | primary | 0 | 0 |
| P2 Implement | 70 | primary and cheaper | 7 | 0 |
| P3 Validate and Accept | 276 | primary | 2 | 0 |
| P4 Ship | 1 | primary | 0 | 0 |

The P4 row covers the first ship pass. It leaves out the wait on the conflict stop and the work after it.

P2 ran its batches in order, because both requirements edit one driver file.

## Self-corrections

| Correction | Avoidable |
|------------|-----------|
| The resume rule changed in design, because a real build log ends with a summary table | yes, with a fixture made from the real template |
| A restart queued a ready step with a live record | yes, with a plan cause for each path into the decision |
| The summary table hid a final resolve line | yes, with a fixture made from the real template |
| A suite failed on a doc step line with two sentences | yes, with a run of the doc suites after the doc edit |

## Suggestions

- P0: read a real record before the design states how to read it.
- P1: name how P3 runs each acceptance criterion.
- P2: build fixtures from the real record template.
- P3: keep any driving script under the Component Paths.
- P4: check the PR for conflicts as soon as other steps merge.

## Postmortems

- `plan/postmortems/2026-12-05-p3-hand-run-script-refused.md`
- `plan/postmortems/2026-12-05-resume-rule-design-rework.md`
- `plan/postmortems/2026-12-05-stop-record-reworks.md`
- `plan/postmortems/2026-12-06-step-pr-conflicts-on-shared-lists.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 2 | 1 | breach |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 427 (run 47597941099) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 2 |

Retrospective: plan/retrospectives/0000737-driver-live-stops-and-resumes-2026-12-06.md
