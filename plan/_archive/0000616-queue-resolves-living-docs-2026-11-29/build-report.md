# Build report - 0000616-queue-resolves-living-docs

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (min) |
|-------|--------|-----------|------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 2 |
| P3 Validate and Accept | 1 | primary | 30 |
| P4 Ship | 0 | primary | not recorded in this report, see the build log |

## Parallelism

No phase ran a parallel batch. U1 and U2 shared no write target, but each unit was one small change, so both ran inline. The P3 docs edit pass ran as one subagent.

## Self-corrections

None in P3. Three build-log check findings at ship, all avoidable. The build log template omits the `Complete:` line and wall clock rules (see 0000673).

## Suggestions

- P0: pull in the backlog entry and delete its folder in the first commit.
- P4: show the phase close rules in the build log template.

Postmortems: none

Inherited failures:

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

All three are in the chart decision row, and step 12 fixes them.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 373 (run 46309266913) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000616-queue-resolves-living-docs-2026-11-29.md
