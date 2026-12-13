---
title: "Retrospective: 2026-12-13 - Build log mark script and template"
summary: "A blameless review of step 0000891. The script work ran clean and CI found three suite breaks from ship edits."
status: "closed"
---
# Retrospective: 2026-12-13 - Build log mark script and template

> Path: `plan/retrospectives/0000891-build-log-mark-script-and-template-2026-12-13.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000891-build-log-mark-script-and-template
**Date:** 2026-12-13

## Summary

The step shipped the `build-log-mark.mjs` kinds and the `Close` command. CI failed three suites after the ship edits, and the agent fixed them in one cycle.

## What helped

- Six small inline units, each with a marker, kept P2 to 6 minutes (`build-log.md` P2 block).
- The mark script wrote the P3 and P4 close lines itself, and `build-log-check.mjs` accepted them (`build-log.md` Complete lines).

## What slowed the work

- CI found three suite breaks that no local run covered (postmortem `plan/postmortems/2026-12-13-mark-script-step-failed-three-suites-in-ci.md`).
- The `src/` mirror needed a second push, because the first fix touched only `ravintio-zero/` (CI run 49109462277, job `validate-branch`).
- The P3 wall clock reads 494 minutes, because the block spans a gap between sessions (`build-log.md` deviation line).

## Keep

- Run `docs-check.mjs ship` before the PR, because it caught the missing living doc edit (`build-log.md` P4 block).

## Change

- Give each step a way to list the suites that read a changed path (`plan/backlog/0000908-suites-that-read-a-changed-file/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| List suites that read a changed path | backlog | `ravintio-zero/scripts/` | a suite for the new script | 0000908, from this retrospective |
