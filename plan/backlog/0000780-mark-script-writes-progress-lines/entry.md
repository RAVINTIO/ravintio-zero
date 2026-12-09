---
title: "Backlog Entry: 0000780 - The mark script writes no In progress line"
summary: "A step edits the build log by hand for progress lines, and marker lines then land out of order."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000780 - The mark script writes no In progress line

**Source feature:** 0000739-status-warns-uncommitted-entries

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

**Source retrospective:** `plan/retrospectives/0000739-status-warns-uncommitted-entries-2026-12-05.md`

---

## Problem

`ravintio-zero/scripts/build-log-mark.mjs` writes `RED:`, `GREEN:`, and `Done:` lines. It writes no `In progress:`, `Tests run:`, or `Rework:` line. A step adds those by hand, with a time that it reads in a separate call. In step 6, a `Done:` line landed below a later `In progress:` line, and the step moved it by hand.

## Suggested Action

Let the script write the other marker kinds, with its own clock read.

## Why Deferred

The change edits the mark script, which is outside the scope of step 6.
