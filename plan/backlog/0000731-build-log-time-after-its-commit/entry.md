---
title: "Backlog Entry: 0000731 - Build log check rejects a time later than its commit"
summary: "Two steps in initiative 0000613 wrote build-log times later than the commit that added them, and no check caught either one."
status: "open"
priority: "medium"
theme: "build-log"
---
# Backlog Entry: 0000731 - Build log check rejects a time later than its commit

**Source feature:** none (initiative retrospective)

**Source phase:** I-E Delivery

**Deferral source:** retrospective `plan/retrospectives/0000613-full-backlog-initiative-2026-12-04.md`

**Date filed:** 2026-12-04

---

## Problem

Two steps of initiative 0000613 logged a time that had not yet happened:

- Step 27 logged P4 `End` and `Complete: P4` as 08:10:00 while the clock read 08:07:55 on 2026-11-30. The step corrected the times before it merged.
- Step 30 logged P0 `End` and `Complete: P0` as 08:12:00. The commit that wrote them, `bc824c1a`, landed at 08:11:34 on 2026-11-30. I-E Delivery corrected the archive.

`build-log-check.mjs` checks marker order, but it never compares a logged time with the commit that adds it.

## Wanted outcome

- `build-log-check.mjs` rejects a build-log time that is later than the committer time of the commit that adds the line.
- The check allows a small clock skew, such as 5 seconds.
- The message names the line, the logged time, and the commit time.

## Tests

- A fixture commit that adds a line timed 60 seconds after the commit fails the check.
- A line timed at or before its commit passes.

## Why Deferred

The initiative retrospective found it at I-E Delivery, after every step had merged.
