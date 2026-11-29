---
title: "Retrospective: 2026-11-29 - queue refuses an unarchived plan"
summary: "A blameless review of step 2, which made the merge queue refuse a step PR that still holds plan/current."
status: "open"
---
# Retrospective: 2026-11-29 - queue refuses an unarchived plan

> Path: `plan/retrospectives/0000615-queue-refuses-unarchived-plan-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000615-queue-refuses-unarchived-plan
**Date:** 2026-11-29

## Summary

The step added a head-tree check to `merge-queue.mjs` and a three-world suite. CI then failed twice and ship stopped once at check 11. The queue items cleared each stop.

## What helped

- The queue items carried exact instructions for each stop, so the step needed no discovery (queue items step-2-ci-fix and step-2-merge-fixture-units).
- The build-log check found the batched markers before archive (build log, check 11 finding).

## What slowed the work

- CI failed on the runner suite because `helpers/queue-archive.sh` was missing from the known-file list (postmortem `plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md`).
- The chart set `Step CI fixes` to `stop`, so the step waited for a human decision (build log, `Blocked:` line).
- The base merge left `plan/backlog/index.md` stale, and a second CI run failed (same postmortem).
- The plan split one fixture task into three units, and check 11 blocked ship (postmortem `plan/postmortems/2026-11-29-batched-fixture-unit-markers.md`).

## Keep

- Run the build-log check before archive, so a finding costs one edit and not a rework (build log, P4 and check 11).

## Change

- Say in the conflict guidance to regenerate `plan/backlog/index.md` with `backlog-index.mjs` and never to edit it by hand (backlog 0000668).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Conflict guidance says to regenerate the backlog index | backlog | `ravintio-zero/standards/roadmap-standards.md` | A test that reads the guidance | 0000668 |
