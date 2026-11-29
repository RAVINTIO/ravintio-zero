# Build report - 0000628-scan-cause-renumbered-list

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 0 |
| P2 Implement | 0 | primary | 34 |
| P3 Validate and Accept | 1 | primary | 1 |
| P4 Ship | 0 | primary | 11 (the End row excludes the CI wait and the check 10 fix) |

## Parallelism

- No phase ran units in parallel. Each unit was one small change.

## Self-corrections

- One. Check 10 stopped the step, and queue item `step-15-check-10-base-merge` fixed the check. The block was avoidable with a merge fixture in the 0000576 suite.

## Improvement suggestions

- P4: check 13 uses a similar commit range. Backlog entry 0000679 files it.

## Postmortems

- `plan/postmortems/2026-11-29-check-10-counts-merged-base-commit.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of this initiative fixes all three.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 360 (run 46309976833) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000628-scan-cause-renumbered-list-2026-11-29.md
