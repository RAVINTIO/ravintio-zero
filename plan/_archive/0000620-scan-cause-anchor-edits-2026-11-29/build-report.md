# Build report - 0000620-scan-cause-anchor-edits

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 8 |
| P3 Validate and Accept | 1 | primary, with one cheaper-tier subagent | 21 |
| P4 Ship | 0 | primary | 0 (the P4 End row was filled before the PR, so it excludes the CI wait) |

## Parallelism

- No phase ran units in parallel. The plan's four units form four batches, because each depends on the one before.
- The P3 baseline wait of about 20 minutes ran while the agent wrote the P3 reports.

## Self-corrections

- One. The new bullet made the scan 22 lines, so seven suites needed a cap of 22. The plan predicted it, so only a single home for the cap would have avoided the rework. Backlog entry 0000666 files that.
- The base merge found an ADR number collision at 0357. The agent renumbered the ADR to 0358 with `id-collisions.mjs`.

## Improvement suggestions

- P0: none.
- P1: none.
- P2: the marker script inserts lines after the phase separator, so the agent moved them into the P2 block by hand. Step 17 of this initiative fixes that.
- P3: the local full suite takes about 25 minutes, so the chart leaves it to CI.
- P4: none.

## Postmortems

- `plan/postmortems/2026-11-29-scan-size-cap-pins.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of this initiative fixes all three.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 392 (run 46256883920) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 3 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000620-scan-cause-anchor-edits-2026-11-29.md
