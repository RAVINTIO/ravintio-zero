# Changelog (0000615-queue-refuses-unarchived-plan, 29 Nov 2026)

**Feature:** Queue refuses a step PR with plan/current
**Version:** set by the merge queue at merge
**PR:** 270

## What changed

- `merge-queue.mjs run` lists the tree of the PR head with `git ls-tree` before the base merge. It stops if the head holds a path under `plan/current/`.
- The queue also stops if the head holds no `plan/_archive/{feature-id}-{date}/build-report.md`. A folder for another feature id does not match.
- A stop makes no commit, no push, and no merge.
- The 13 queue suites commit an archive build report in their fixture step branches. A shared helper, `helpers/queue-archive.sh`, writes it.
- A new suite, `test-0000615-req-001-003-queue-refuses-unarchived.sh`, covers the three cases.
- The roadmap standards list the check as action 2 of `run`, and `docs/dependency-graph.md` names it.

## Why

On 2026-11-27 the queue merged PR #254 for step 36 of initiative 0000544 while the branch still held `plan/current/`. Step 37 then conflicted, and the coordinator archived the folder by hand in PR #257.

## Deviations

- The queue prints the stop text without the `I-D Advance: Blocked:` prefix, because the driver adds it. The requirements and the roadmap standards state this.
- The fixture edits came after the check, not in the planned batch. The agent ran the queue suites first to observe the failures.
- Units U3a, U3b, and U3c became one unit, U3 fixtures, because the step built them together. Queue item step-2-merge-fixture-units.
- The agent ran every unit inline and dispatched no subagent for them, because each unit is one file or a small edit.

## Validation results

Recorded in the build report. The full suite runs in CI.

## Skipped phases

None.
