---
title: "Retrospective: 2026-11-29 - plan names both test trees"
summary: "A blameless review of step 14 of initiative 0000613, and the change it files."
status: "open"
---
# Retrospective: 2026-11-29 - plan names both test trees

**Mode:** run
**Subject:** 0000627-plan-names-both-test-trees
**Date:** 2026-11-29

## Summary

The step added a `Source copy` sentence to the `New test file` cause and one suite in both test trees. CI passed on the first full run after one backlog index conflict.

## What helped

- The step edited the existing cause line, so the 22-line cap suites needed no change (`plan/_archive/0000627-plan-names-both-test-trees-2026-11-29/execution-plan.md`, Test impact table).
- Starting the P0 baseline at once let the run overlap the 25-minute suite with P0 to P2 (`build-log.md`, P0 Notes).
- The backlog index rebuild resolved the merge conflict in one command (`build-log.md`, Merge note).

## What slowed the work

- Several commits failed the prose hook on a passive or long sentence (build log, P0 to P3 commits).
- A command naming the scratch folder by its literal path failed `gate-write`, and the step retyped it (`plan/backlog/0000668-gate-write-blocks-scratch-path-in-command/entry.md`).
- `build-log-check.mjs` wanted a plain number in `Wall clock` and a `Complete: P{n}` line per closed phase. The template block shows neither.

## Keep

- Pull in entries that ask for the same change as one step (`initiative.md`, step 14 row).

## Change

- Tell a step to write scratch output through `$RAVINTIO_STEP_TMP` (backlog entry 0000668).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Allow or document the scratch folder in `gate-write` | pack maintainer | `ravintio-zero/hooks/` and the P0 baseline rule | A test that runs a command with the scratch path | `plan/backlog/0000668-gate-write-blocks-scratch-path-in-command/entry.md` |
