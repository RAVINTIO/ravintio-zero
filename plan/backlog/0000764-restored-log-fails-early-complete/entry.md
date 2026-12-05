---
title: "Backlog Entry: 0000764 - A restored build log fails the early completion check"
summary: "After the chart's conflict recovery, build-log-check.mjs counts a sibling step's commit as this run's artefact."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000764 - A restored build log fails the early completion check

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The chart tells a step to restore `plan/current/build-log.md` when its PR conflicts after the archive. Check 13 of `build-log-check.mjs` then starts its commit range at the restore commit. The range holds the merged commits of the base branch. The check reported `Early Complete` for P2 and P4, with the time of sibling commit 590f7142. The same log passed the check before the first archive.

## Suggested Action

Start the range at the first commit that added the log, or leave out commits that came from the base branch.

## Why Deferred

The change edits the ship check, outside this run.
