# Build report - 0000638-refuse-boot-file-link

**Run speed:** standard

## Phases

| Phase | Wall clock (minutes) | Agents | Model tier | Parallel batches |
|-------|----------------------|--------|------------|------------------|
| P0 Discovery | 1 | 0 | primary | 0 |
| P1 Plan | 1 | 0 | primary | 0 |
| P2 Implement | 3 | 0 | primary | 0 |
| P3 Validate and Accept | 22 | 0 | primary | 0 |
| P4 Ship | 1 | 0 | primary | 0 |

## Parallelism

None used. U-001 and U-002 shared no write target and could run together. The agent ran them in one context, because each is one script and one suite.

## Self-corrections

None.

## Improvement suggestions

- P0 and P1: run the prose check on each new record before the first commit. Backlog entry 0000686 files it.
- P3: the 22 minutes were the wait for the P0 baseline run. The chart left the full suite to CI.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of initiative 0000613 fixes these. No new entry filed.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0.

## Retrospective

Retrospective: plan/retrospectives/0000638-refuse-boot-file-link-2026-11-29.md
