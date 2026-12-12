---
title: "Backlog Entry: 0000759 - A script closes a phase block"
summary: "A session fills a phase block's wall clock by hand, and the ship check then fails a wrong number."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000759 - A script closes a phase block

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`build-log-mark.mjs` writes unit markers, but no script closes a phase block. This run filled the P3 wall clock by hand as 13. The clock times gave 11.7 minutes, and `build-log-check.mjs` failed ship. See `plan/retrospectives/0000738-reserve-ids-against-base-2026-12-05.md`.

## Suggested Action

Add a command that reads the clock, fills `End` and `Wall clock`, and adds the `Complete:` line.

## Why Deferred

The change edits a pack script outside this run.
