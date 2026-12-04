---
title: "Retrospective: 2026-11-29 - Clean-clone suite gaps"
summary: "A blameless review of step 12, which fixed clean-clone path gaps in three suites."
status: "open"
---
# Retrospective: 2026-11-29 - Clean-clone suite gaps

> Path: `plan/retrospectives/0000625-clean-clone-suite-gaps-2026-11-29.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000625-clean-clone-suite-gaps
**Date:** 2026-11-29

## Summary

The step fixed the clean-clone path gaps in three suites and shipped as PR #286. Ship stopped twice at the build-log check and once at CI before it closed.

## What helped

- The postmortems named the root cause of each stop, so each fix was small (`plan/postmortems/2026-11-29-suite-src-copy-root-depth.md`).
- Queue items gave the human's approved fix for each stop (`plan/.initiative-queue/`).

## What slowed the work

- Check 11 flagged three RED lines that shared one time. The plan listed one inline batch as three units (build log, 2026-11-29T20:58:31Z).
- Check 10 flagged the P2 start against a commit that arrived through the base merge (build log, 2026-11-29T21:53:12Z).
- The base branch filed backlog id 0000679 while this step also filed it. CI `validate-branch` failed on the duplicate (CI run 46319314218).

## Keep

- Walk up from the suite folder to the repo root, so one suite works in both copies (`plan/postmortems/2026-11-29-suite-src-copy-root-depth.md`).

## Change

- The plan skill should list an inline batch as one unit. The owner is the pack maintainer, and a plan test verifies it.
- Backlog ids reserved on a step branch should survive a base merge. `reserve-id.mjs` could re-check the id on the merge.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List an inline batch as one unit | pack maintainer | `.claude/skills/ravintio-plan/` | A plan test for the rule | `plan/backlog/0000681-inline-batch-plans-one-unit/entry.md`, from this retrospective |
