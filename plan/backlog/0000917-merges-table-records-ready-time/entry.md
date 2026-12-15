---
title: "Backlog Entry: 0000917 - The merges table records the ready time as the merge time"
summary: "The Merged at column holds the time a step became ready, which can come days before the merge."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000917 - The merges table records the ready time as the merge time

**Source feature:** claude-code-launcher initiative 0000114

**Source phase:** I-E Delivery

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

In claude-code-launcher initiative 0000114, the `## Merges` table lists step 4 with `Merged at` set to `2026-12-10T22:34:49Z`. The merge commit `e539751` landed at 12:40 on 2026-12-13. Step 3 shows `2026-12-13T13:05:43Z`, and its merge landed at 13:08. Both values match the time each step wrote `ready`.

The watcher also printed no event when step 4 merged. Entry 0000716 already covers the status script, which counted 3 merged while the remote showed 4.

Source: claude-code-launcher retrospective `plan/retrospectives/0000114-ccl-knows-where-work-stands-initiative-2026-12-13.md`, initiative question 4.

## Suggested Action

Write the time from the merge commit in the `Merged at` column. Have the watcher print one event line for each `I-D Advance: Complete: step {n} merged` line.

## Why Deferred

The merge queue and the watcher belong to the pack. The wrong time didn't block delivery.
