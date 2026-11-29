---
title: "Retrospective: 2026-11-29 - Cleanup keeps worktrees with unsaved work"
summary: "A blameless review of step 5, which made delivery cleanup keep a worktree with uncommitted files or unpushed commits."
status: "open"
---
# Retrospective: 2026-11-29 - Cleanup keeps worktrees with unsaved work

> Path: `plan/retrospectives/0000618-cleanup-keeps-dirty-worktrees-2026-11-29.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000618-cleanup-keeps-dirty-worktrees
**Date:** 2026-11-29

## Summary

The step changed one script, added two suites, and updated two docs. It had no rework and no stop. One PR conflict and one CI duration breach slowed the close.

## What helped

- The 0000581 suite already built fixture worktrees, so the new suites reused its pattern (`ravintio-zero/tests/test-0000581-req-001-004-cleanup-script.sh`).
- A by-hand run in a scratch repo showed the kept and removed cases beside each other (`plan/_archive/0000618-cleanup-keeps-dirty-worktrees-2026-11-29/verification-report.md`).

## What slowed the work

- The P0 baseline suite took about 30 minutes, and P3 waited on it (`build-log.md`, P3 `Baseline:` line).
- PR #279 conflicted on `plan/backlog/index.md`. The step pulled in its entry on a branch that was behind the initiative branch (`build-log.md`, P4 block).
- The longest CI run took 428 seconds against a 420-second threshold (`build-report.md`, Workflow governance).
- Two Bash calls failed before they ran. The `block-forced-add` guard read a `git add` with a variable in a heredoc as unsafe, and `gate-write` refused a scratch path under the repo. The step repeated both calls with literal paths and a path outside the repo.

## Keep

- Keeping a worktree on any failed check, so no failure path deletes unsaved work (`ravintio-zero/scripts/initiative-cleanup.mjs`, `unsavedWork`).

## Change

- Ship Step 4 and Step 8 name literal paths for `git add`, so a heredoc with a variable no longer trips the guard. Backlog entry 0000589 covers this in step 23.
- The CI threshold of 420 seconds trips on a normal run. The initiative retrospective reviews it.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Literal `git add` paths in the ship archive step | step 23 of initiative 0000613 | `ravintio-zero/skills/ravintio-ship/SKILL.md` | the step's own test | backlog entry 0000589, no new entry |
| Review the CI duration threshold | initiative retrospective | `ravintio-zero/scripts/workflow-metrics.mjs` | the next breach count | none, raised at delivery |
