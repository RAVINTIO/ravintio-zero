# Changelog (0000639-grep-q-pipefail-check, 30 Nov 2026)

**Feature:** Style test for grep -q under pipefail
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- A new style test, `test-0000639-req-001-grep-q-pipefail-style.sh`, scans every `*.sh` file under `tests/`. It fails on a pipe into `grep` with a quiet option in a suite that sets `pipefail`.
- 64 suites in both test trees now drop `q` from the `grep` options and send the output to `/dev/null`. This covers 122 pipes on 121 lines, and `grep` now reads all its input.
- The style test holds a reviewed list for a hit that stays. The list is empty because the change converts every hit.
- ADR-0371 records the decision.

## Why

`grep -q` exits at its first match. Under `pipefail`, the writer can then end on SIGPIPE, and the pipeline reports failure. This made the old-name guard fail at random in 0000561. Backlog entry 0000597 filed the gap.

## Deviations

- The agent ran units U-001 to U-003 inline and dispatched no subagent, because the units depend on each other.
- The plan counted 110 lines in 61 suites. The style test scan also found 3 regression copies and pipes that the first search missed, so 122 pipes in 64 files changed.

## Validation results

The full suite passed in a clean clone: 561 feature suites and 19 regression suites, with no failure. Each of 64 edited suites gave the same result before and after the change.

## Skipped phases

None.
