# Build report - 0000615-queue-refuses-unarchived-plan

**Run speed:** `standard`

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|-----------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 3 |
| P2 Implement | 0 | primary | 5 |
| P3 Validate and Accept | 1 | primary | 29 |
| P4 Ship | 0 | primary | 1 as logged. The CI stop, the fixes, and the closing push ran after that. |

## Parallelism

- One subagent ran, for the P3 docs edit pass.
- The plan listed units U3a, U3b, and U3c as separate units. The step built them together, so they became one unit, U3 fixtures.
- Every unit ran inline in the orchestrator context.

## Self-corrections

| Cause | Avoidable | Note |
|-------|-----------|------|
| The new helper `helpers/queue-archive.sh` was missing from the known-file list in `run-tests.sh` | Yes | The runner suite names the list. A local run of that suite would have found it. |
| The base merge left `plan/backlog/index.md` stale | Yes | The conflict guidance does not say to regenerate the index. Backlog entry 0000666 files the fix. |
| Check 11 blocked ship on the three batched fixture units | Yes | The plan split one task into three units. See the postmortem. |

## Suggestions

- P1: size units to match how the step builds them. Check 11 found three units that shared one time.
- P2: run the runner suite after adding a helper under `ravintio-zero/tests/helpers/`.
- P2: regenerate `plan/backlog/index.md` with `backlog-index.mjs` after every conflict in it.

## Postmortems

- `plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md`
- `plan/postmortems/2026-11-29-batched-fixture-unit-markers.md`

Inherited failures:

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 2 | 0 |
| test | inline | 2 | 0 |

Retrospective: plan/retrospectives/0000615-queue-refuses-unarchived-plan-2026-11-29.md
