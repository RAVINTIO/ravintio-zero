---
title: "Build Report - 0000736-never-reword-past-a-guard"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000736-never-reword-past-a-guard

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 66 |
| P3 Validate and Accept | 1 | sonnet | 40 |
| P4 Ship | 0 | primary | see the archived build log |

## Parallelism

The one requirement was a single text unit, so P2 ran it inline. The baseline run and the branch suite run ran at the same time.

## Self-corrections

| Correction | Avoidable | Cause |
|------------|-----------|-------|
| Two suites pinned the exception stop row count | yes | The impact scan had no cause for suites that read a section |
| A block message could name a design edit as a route | yes | No plan step read the text that the new permission pointed to |

## Suggestions

- P1: search for suites that read an edited section by its heading.
- P2: start the full suite after the baseline ends, and compare the run times.
- P3: run the security review before the first full suite run, so a text fix costs no rerun.

## Other events

- The initiative branch moved during the run. The step merged it and renumbered three backlog ids.
- `gate-write` blocked one scratch script under the step temp folder.

## Postmortems

- `plan/postmortems/2026-12-05-hook-block-rule-rework.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 2 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 428 (run 47471320175) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| unclassified | unclassified | 0 | 2 |

Retrospective: `plan/retrospectives/0000736-never-reword-past-a-guard-2026-12-05.md`
