---
title: "Retrospective: 2026-11-29 - scan cause for a renumbered list"
summary: "A blameless review of step 15, which added a plan scan cause and then fixed check 10 of the build-log check."
status: "open"
---
# Retrospective: 2026-11-29 - scan cause for a renumbered list

> Path: `plan/retrospectives/0000628-scan-cause-renumbered-list-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000628-scan-cause-renumbered-list
**Date:** 2026-11-29

## Summary

The step added the `Renumbered list` scan cause and shipped it with a passing suite. Check 10 stopped the step at P4, and a queue item fixed the check.

## What helped

- A queue item named the choice, the files, and the two fixtures, so the fix needed no design change (`plan/.initiative-queue/step-15-check-10-base-merge/item.md`).
- The postmortem check and the prose hook caught two gaps before the push (`plan/postmortems/2026-11-29-check-10-counts-merged-base-commit.md`).

## What slowed the work

- Check 10 stopped the step although the P2 start was in order. The check counted a base commit that arrived through a merge (build log, `Resolved:` line).
- The closing push left PR #284 in conflict with the initiative branch, so no CI ran until the step merged the base again (`gh pr checks 284`).

## Keep

- Log the P2 start when the phase begins. The fix kept that rule and changed the check (`plan/postmortems/2026-11-29-check-10-counts-merged-base-commit.md`).

## Change

- Give check 13 the same range as check 10 (`ravintio-zero/scripts/build-log-check.mjs`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Give check 13 the first-parent range of check 10 | a later step | `ravintio-zero/scripts/build-log-check.mjs` | a suite with a merged base fixture | `plan/backlog/0000679-check-13-merged-base-commit/entry.md`, from this retrospective |
