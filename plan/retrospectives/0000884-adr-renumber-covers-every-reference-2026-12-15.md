---
title: "Retrospective: 2026-12-15 - ADR renumber covers every reference"
summary: "A blameless review of step 8 of initiative 0000876, and the changes it files."
status: "open"
---
# Retrospective: 2026-12-15 - ADR renumber covers every reference

> Path: `plan/retrospectives/0000884-adr-renumber-covers-every-reference-2026-12-15.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000884-adr-renumber-covers-every-reference
**Date:** 2026-12-15

## Summary

The step made the id renumber report what it rewrites, skips, misses, and cannot fix. Two of the three charted entries were already built or half built, so the step closed one and finished the other. No requirement needed rework, and CI passed on the first push.

## What helped

- P0 grepped for each entry first and found the fix for 0000836 and half of 0000810 in earlier commits (build log, P0 block). The step then built only what remained.
- The test world of `test-0000485-req-002-queue-renumbers.sh` served as a base for the queue suite, so the queue stop needed no new fixture (build log, P2 block).
- The result array carries the new data as properties, so no existing caller changed (ADR 0408).

## What slowed the work

- The queue item that filed entry 0000919 did not mention the backlog index. The base commit held the entry with no index row, and `test-0000321-req-005-applied.sh` failed in the baseline (build log, P2 block, `Baseline:` line).
- The P2 suite output ended with an extra `done` line, and the ack commit changed a file outside `plan/current/`. P3 could not reuse the run and started a fresh 34 minute suite (build log, P3 block, `Suite reuse:` line).
- The earlier session lost its build log, so this session started P0 again (`plan/_archive/0000884-adr-renumber-covers-every-reference-2026-12-15/build-report.md`).
- CI took 441 seconds, above the 420 second threshold (build report, workflow governance table).

## Keep

- Check each charted entry against `git log` for the script before P0 writes the brief.

## Change

- The queue rule for a filed entry should tell the step to regenerate the backlog index. Filed as 0000920.
- The ack should come before the P2 suite run, and a run should end on its exit line. Open entry 0000916 covers the ack.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Regenerate the backlog index when a step files an entry | pack maintainer | `ravintio-zero/standards/roadmap-standards.md`, rule `icrun-queue` | A suite reads the rule text | 0000920 |
| Write the ack before the P2 suite run | pack maintainer | `ravintio-zero/skills/ravintio-implement/SKILL.md` | A suite reads the ordering rule | 0000916, already open |
