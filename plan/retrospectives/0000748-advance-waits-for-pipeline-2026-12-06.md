---
title: "Retrospective: 2026-12-06 - I-D Advance waits for the pipeline and fixes ids"
summary: "A blameless review of step 15 of initiative 0000733 and the changes it files."
status: "closed"
---
# Retrospective: 2026-12-06 - I-D Advance waits for the pipeline and fixes ids

**Mode:** run
**Subject:** 0000748-advance-waits-for-pipeline
**Date:** 2026-12-06

## Summary

Steps and activation now wait for the pipeline run of the PR head. The run had no rework and no stop. Its own base merge used the new id command.

## What helped

- The base merge brought three colliding ids, and the new `id-collisions.mjs` command renumbered them in one call (`build-log.md` in the archive, the `Id collisions:` line).
- The improvement review found two fail-open paths in the wait before P3 (`build-log.md`, the `Improve: REQ-002` line).
- The security review ran new scripts in scratch repos and found no critical or high finding (`security-report.md` in the archive).

## What slowed the work

- The P3 docs edit pass moved two doc lines after the P2 suite run, so P3 could not reuse the run (`build-log.md`, the `P3 suite reuse` line).
- The base merge failed the docs check by one word in `docs/how-zero-works.md` (`build-log.md`, the base merge line).
- The `RED:` line of U-1 reached the log late (`build-log.md`, the note under the U-1 markers).

## Keep

- Run a new script on real input before the security review (`verification-report.md` in the archive).

## Change

- Run the docs edit pass in P2 before the full suite, so P3 reuses the run (backlog entry 0000806).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Move the docs edit pass before the P2 full suite | backlog | the implement and validate skills | a suite that pins the order | 0000806, which names this retrospective |
