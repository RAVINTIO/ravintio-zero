---
title: "Retrospective: 2026-11-29 - Empty-input prompt"
summary: "A blameless review of step 24 of initiative 0000613."
status: "open"
---
# Retrospective: 2026-11-29 - Empty-input prompt

**Mode:** run
**Subject:** 0000637-empty-input-criterion
**Date:** 2026-11-29

## Summary

The step added one prompt to the requirement template and one suite. It ran in 32 minutes with no rework.

## What helped

- Rule anchors let the test read the prompt without a pinned line number (`ravintio-zero/tests/test-0000637-req-001-empty-input-prompt.sh`).
- The chart's pack-edit and suite-limit rows answered two forks with no stop (`build-log.md`, P0 block).

## What slowed the work

- `gate-write` blocked the baseline run before the design existed, and it blocked a bare file name after `cd` (build log, P0 Deviation line).
- The base suite took 28 minutes, and the step waited on it before P3 closed (`build-log.md`, P3 block).

## Keep

- Inline units for one-file changes. Each unit needed no subagent (`build-log.md`, P2 block).

## Change

- The start actions and `gate-write` disagree on when the baseline run may write (`plan/backlog/0000682-baseline-before-design-blocked/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Allow the baseline output before the design, or reorder the start actions | pack maintainer | `ravintio-zero/hooks/`, orchestrator start actions | A suite that starts a baseline run with no design | `plan/backlog/0000682-baseline-before-design-blocked/entry.md` |
