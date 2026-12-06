---
title: "Retrospective: 2026-12-06 - A restart merges the initiative tip"
summary: "A blameless review of step 7, which made a driver restart merge the initiative tip into a worktree with commits of its own."
status: "open"
---
# Retrospective: 2026-12-06 - A restart merges the initiative tip

> Path: `plan/retrospectives/0000740-restart-merges-initiative-tip-2026-12-06.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000740-restart-merges-initiative-tip
**Date:** 2026-12-06

## Summary

The step reused `coordinator-merge.mjs` and `id-collisions.mjs` for the restart merge, with a new fixture suite of 26 assertions. CI failed two suites on the first run and passed on the second. The step also filed nine queue items and two run findings as backlog entries.

## What helped

- `coordinator-merge.mjs` already resolved the shared files and aborted on any other conflict, so the step wrote no merge logic (`plan/_archive/0000740-restart-merges-initiative-tip-2026-12-06/design.md`, section Engineering Layer).
- The suite fixture `scheduler-fixture.sh` built a real repo with a bare origin, so every criterion ran against real git (build-log line `GREEN: U1`).
- The baseline run overlapped P0 to P3 and finished clean (build-log line `Baseline recorded: 0 failures on 0be6828f`).

## What slowed the work

- CI failed two suites that the local run left out. The fix took one more push and one more CI run of about 6 minutes (build-log `Rework: REQ-001`, postmortem `plan/postmortems/2026-12-06-edit-broke-doc-limit-and-header-pins.md`).
- The step waited about 25 minutes for the baseline run after P3 had finished its other work (build-log lines `Complete: P2` and `Baseline recorded`).
- A `git add` with a variable and a scratch file under `.t/` each met a hook block. The step switched to literal paths and a path outside the repo (build report, section Other events).

## Keep

- Reuse a script that the coordinator already runs when the driver needs the same merge. Both paths then resolve the same shared files (`design.md`, section Engineering Layer).

## Change

- The plan scan should list the suites that name an edited doc or read a script header (postmortem `2026-12-06-edit-broke-doc-limit-and-header-pins.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Add scan causes for a manifest doc edit and a script header edit | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000828, from this retrospective and the postmortem |
