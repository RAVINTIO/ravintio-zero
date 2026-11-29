---
title: "Retrospective: 2026-11-29 - ID collisions accept seven-digit ADR ids"
summary: "A blameless review of step 10 of initiative 0000613, and the changes it files."
status: "open"
---
# Retrospective: 2026-11-29 - ID collisions accept seven-digit ADR ids

**Mode:** run
**Subject:** 0000623-seven-digit-adr-collisions
**Date:** 2026-11-29

## Summary

The step widened the ADR pattern in `id-collisions.mjs` to four to seven digits and kept the width on rename. CI passed on the first run, with no rework loop.

## What helped

- The chart's Decisions rows answered every fork, so P0 asked no question (`plan/_archive/0000623-seven-digit-adr-collisions-2026-11-29/build-log.md`, P0 block).
- The archived design and build log of an earlier step gave a format to copy (`plan/_archive/0000629-pin-update-marker-2026-11-29/`).
- A throwaway-repo test world proved the rename end to end (`ravintio-zero/tests/test-0000623-req-001-seven-digit-adr.sh`).

## What slowed the work

- The marker script wrote `RED:`, `GREEN:`, and `Done:` lines after the phase block, so the agent moved them by hand (build log, P2 block).
- The step PR conflicted with the initiative branch after another step merged. The shared-file resolver stopped on a hunk that edited a long overview line, so the agent resolved it by hand (PR 287 merge commit).
- The P0 baseline suite ran about 27 minutes (`.t/baseline.out`, start 21:37, end 22:04).

## Keep

- Write the plan from the archive of a similar step, then check it with `consistency-check.mjs` (build log, P1 block).

## Change

- Marker lines belong inside the phase block. Step 17 of initiative 0000613 builds that fix, and its test verifies it.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Insert markers inside the phase block | initiative step 17 | `ravintio-zero/scripts/build-log-mark.mjs` | The step 17 suite | Backlog entry 0000593, already charted |
