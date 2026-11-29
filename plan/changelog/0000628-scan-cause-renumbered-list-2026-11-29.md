# Changelog (0000628-scan-cause-renumbered-list, 29 Nov 2026)

**Feature:** Plan scan cause for a renumbered list
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The plan's Test impact scan has a `Renumbered list` cause. It tells the plan to grep the tests for `step {n}` and `^{n}\.` for each changed number, and to grep the fixtures for the list text.
- The pointer sentence of the plan `SKILL.md` joins the scan paragraph, so the scan keeps its 22 lines.
- One suite, `test-0000628-req-001-renumbered-list-cause.sh`, checks the cause, the scan size, and the match of the two trees.
- The architecture overview describes the cause.
- The step pulls in backlog entry 0000594.

## Why

A run that renumbered the Discovery Start Actions broke two suites that pinned the old numbers. The plan did not list them, and P2 found them late.

## Deviations

- The agent ran units U-1 and U-2 inline and dispatched no subagent, because each unit is one small change. One subagent ran the docs edit pass.
- The new cause needed one line. The agent freed it by merging the pointer sentence into the scan paragraph. This leaves the nine cap suites unchanged.

## Validation results

- The new suite and eighteen impact suites pass.
- The baseline run of the base commit failed only the 3 known suites. The full suite on `HEAD` runs in CI.

## Skipped phases

None.
