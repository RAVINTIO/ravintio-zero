---
title: "Retrospective: 2026-11-29 - Marker insert position"
summary: "A blameless review of step 17, which moved the marker line above the summary divider."
status: "open"
---
# Retrospective: 2026-11-29 - Marker insert position

**Mode:** run
**Subject:** 0000630-marker-insert-position
**Date:** 2026-11-29

## Summary

The step moved each marker line above the divider that precedes `## Summary`. The code change was small. The baseline wait and one merge conflict took most of the time.

## What helped

- The step's own `GREEN:` and `Done:` calls landed above the divider, so the fix proved itself on the live log (`plan/_archive/0000630-marker-insert-position-2026-11-29/build-log.md`).
- Chart decision rows answered the pack-edit and full-suite forks with no stop (build log, P0 block).

## What slowed the work

- The baseline suite took about 22 minutes and held P3 (build log, P3 wall clock 23).
- The PR conflicted on ADR number 0363 and two living docs after a sibling step merged (commit 7d0d8d46).

## Keep

- Reserve the ADR number in P1 and commit the counter alone (`docs/adr/.next-id`).

## Change

- Use the named fast baseline command so P3 does not wait on the full suite (step 21 of the chart).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Named fast baseline command | Initiative 0000613 | step 21, `0000634-fast-baseline-command` | The step 21 criterion | Charted step 21, no new entry |
