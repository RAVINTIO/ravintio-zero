---
title: "Changelog: 0000740-restart-merges-initiative-tip"
summary: "The driver merges the initiative tip into a restarted step worktree that holds commits of its own."
status: "active"
version: "0.1.0"
---
# Changelog (0000740-restart-merges-initiative-tip, 6 Dec 2026)

**Feature:** A restart merges the initiative tip
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `refreshWorktree` in `initiative-run.mjs` merges the initiative tip into a step worktree that holds commits of its own.
- The merge runs `coordinator-merge.mjs`, which resolves conflicts on the shared files.
- The driver then runs `id-collisions.mjs` on the merge commit and commits any renumber.
- A conflict outside the shared files, or a script that cannot run, stops the driver with a `Blocked:` line.
- A worktree with no commit of its own still fast-forwards.
- `COORDINATOR_MERGE_BIN` replaces the merge script path in tests.
- The `driver-refresh-worktree` rule, the architecture overview, the dependency graph, and `how-zero-works.md` describe the merge.
- Both pack trees hold the change.

## Why

A restarted step with one commit stayed behind the initiative tip. Scripts that later steps added were missing. Backlog entry 0000688 asked for the merge.

## Deviations

- The agent built both units in the main session and dispatched no subagent.
- The `how-zero-works.md` edit shortened item 4 of the initiative list to stay within the 800 word limit.

## Validation results

- 8 of 8 acceptance criteria behaved as written in a real git fixture.
- 51 affected suites passed. The full suite on this branch runs in CI.
- The baseline on the base commit passed 614 feature suites and 19 regression suites.
- The security review found one medium and two low items, and nothing higher.
- No live initiative run restarted a step with a real `claude` session.
- The step filed backlog entries 0000818 to 0000826 from the queue.
- It filed backlog entry 0000827 from the run.

## Skipped phases

None.
