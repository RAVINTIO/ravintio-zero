---
title: "Retrospective: 2026-11-29 - Design first and root paths"
summary: "A blameless review of step 19, which added the design-first and root-path sub-bullets to the P0 start actions."
status: "open"
---
# Retrospective: 2026-11-29 - Design first and root paths

> Path: `plan/retrospectives/0000632-design-first-root-paths-2026-11-29.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000632-design-first-root-paths
**Date:** 2026-11-29

## Summary

The step added two sub-bullets and one suite, with no rework and no stop. The P0 baseline run set the pace, and CI passed on the first push.

## What helped

- Step 18 left a complete archive that served as a model for each artifact (`plan/_archive/0000631-sentinel-own-call-2026-11-29/`).
- The hook runs in P3 confirmed both stated causes by exit code (`plan/_archive/0000632-design-first-root-paths-2026-11-29/verification-report.md`).

## What slowed the work

- The P0 baseline suite took about 28 minutes, and the P2 and P3 work waited on it (`build-log.md`, P0 baseline line and P2 `Baseline recorded:` line).
- A `cd plan/current` call with a bare file name hit the block that this step documents. The start actions held no sentence about root paths yet.
- A `git add` that took a folder from a shell variable met `block-forced-add` during archive. Ship Step 4 does not say to write literal paths.

## Keep

- Writing `design.md` first in its own call, then every path from the repo root (`plan/_archive/0000632-design-first-root-paths-2026-11-29/build-log.md`, P0 block).

## Change

- Ship Step 4 and Step 8 name literal paths for `git add`, so the archive call passes `block-forced-add`. Backlog entry 0000589 covers this in step 23 of initiative 0000613.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Literal `git add` paths in the ship archive step | step 23 of initiative 0000613 | `ravintio-zero/skills/ravintio-ship/SKILL.md` | the step's own test | backlog entry 0000589, no new entry |
