# Build report - 0000619-activate-accepts-early-branch

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) | Parallel batches |
|-------|--------|-----------|----------------------|------------------|
| P0 Discovery | 0 | primary | 2 | 0 |
| P1 Plan | 0 | primary | 1 | 0 |
| P2 Implement | 0 | primary | 3 | 0 |
| P3 Validate and Accept | 1 | primary | 28 | 0 |
| P4 Ship | 0 | primary | not recorded | 0 |

The P4 `End` time marks the build-log check. The PR and the CI wait of 440 seconds followed it.

## Parallelism

No phase used parallelism. The two P2 units shared one test world and ran inline. P1 wrote the artifacts in one pass, because each depends on the story map.

## Self-corrections

0. The commit hook rejected four commits on prose lines. Each was avoidable with a prose check before the commit.

## Improvement suggestions

- P0: none.
- P1: run `prose-check.mjs check` on the plan artifacts before the first commit.
- P2: none.
- P3: the 28-minute wait was the baseline suite. Start it before the P0 artifacts, as the start actions already say.
- P4: none.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes all three. No backlog entry is needed.

## Filed items

- Backlog entry 0000672, the CI duration threshold breach.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 440 (run 46304722297) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 2 | 0 |

Retrospective: plan/retrospectives/0000619-activate-accepts-early-branch-2026-11-29.md
