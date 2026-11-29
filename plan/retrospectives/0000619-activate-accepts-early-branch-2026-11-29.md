---
title: "Retrospective: 2026-11-29 - Activation accepts an early branch"
summary: "A blameless review of step 6, which let initiative-activate.mjs take a named draft for an early initiative branch."
status: "open"
---
# Retrospective: 2026-11-29 - Activation accepts an early branch

> Path: `plan/retrospectives/0000619-activate-accepts-early-branch-2026-11-29.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000619-activate-accepts-early-branch
**Date:** 2026-11-29

## Summary

The step changed one script, one standard, and two suites, with no rework and no stop. CI passed on the first push of the PR head.

## What helped

- Test world helpers in `test-0000399-req-001-activate.sh` gave a model for the new suite, so the first run showed the intended 10 failures (`plan/_archive/0000619-activate-accepts-early-branch-2026-11-29/build-log.md`, `RED: U-1`).
- The P0 start actions started the baseline suite first, so its result was ready at P3 (`build-log.md`, P3 block).

## What slowed the work

- The commit hook rejected four commits on prose lines. The design, the requirements, and the verification report held long sentences and passive phrases.
- A redirect to the step scratch folder met `gate-write` after the archive removed `plan/current/design.md`. Backlog entry 0000649 covers the bare-name case. This case differs (`.t/` path).

## Keep

- Reading the draft into memory before the branch switch, and a test for each unsafe path (`src/ravintio-zero/scripts/initiative-activate.mjs`, `findDraft`).

## Change

- The CI duration threshold of 420 seconds flags a green run. Backlog entry 0000671 files the profile and the threshold change.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Raise the CI duration threshold or add shards | pack maintainer | `ravintio-zero/scripts/workflow-metrics.mjs` | A green run shows `ok` in the table | `plan/backlog/0000671-ci-duration-threshold-breach/entry.md`, from this retrospective |
