---
title: "Retrospective: 2026-12-15 - P0 start order and baseline timing"
summary: "A blameless review of step 19, which fixed the P0 start order and added suite timing and a CI baseline."
status: "open"
---
# Retrospective: 2026-12-15 - P0 start order and baseline timing

**Mode:** run
**Subject:** 0000895-p0-start-order-and-baseline-timing
**Date:** 2026-12-15

## Summary

The step shipped four backlog entries in four inline units. P0 to P2 took 9 minutes, and P3 took 26 minutes because it waited for the baseline run.

## What helped

- Writing the failing test before each change gave a clean RED and GREEN for each unit (`plan/_archive/0000895-p0-start-order-and-baseline-timing-2026-12-15/build-log.md`, u1 to u3).
- The suites that `## Test impact` names caught no regression. All 22 passed (`acceptance-evidence.md`).
- The baseline run started in the background at P0, so P0 to P2 ran beside it (build log, `Suite run: baseline ended`).

## What slowed the work

- The first baseline launch wrote inside the worktree and `gate-write` blocked it before the design existed (build log, P0 `Baseline:` line).
- A `GREEN:` mark ran after a failed suite. The log held a false line until the agent removed it (build log, u4).
- One CI job stayed `in_progress` for 20 minutes after all its steps passed, and a rerun cleared it (PR 358, job 152802278032).
- The strict-mode ack held a timestamp, and the hook asked for the session id (commit `0000895: Write the session id to the strict ack`).

## Keep

- Log a `Suite run:` line for each suite run, so a slow run shows its cause (build log, `Suite run: baseline ended`).

## Change

- Name a baseline output folder that `gate-write` allows before the design exists (entry 0000923).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name a sanctioned baseline output folder | pack maintainers | `orchestrator-p0-start-actions.md`, rule `p0-start-baseline` | A suite case that pins the folder name | `plan/backlog/0000923-baseline-output-folder-before-design/entry.md`, from this retrospective |
