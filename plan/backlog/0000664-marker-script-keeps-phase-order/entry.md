---
title: "Backlog Entry: 0000664 - Marker script writes lines under the open phase"
summary: "build-log-mark.mjs appends RED, GREEN, and Done lines before the Summary heading, so they land under the last phase block and not under the open one."
status: "open"
priority: "low"
theme: "dispatch"
---
# Backlog Entry: 0000664 - Marker script writes lines under the open phase

**Source feature:** 0000617-build-log-marker-order

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

**Source retrospective:** `plan/retrospectives/0000617-build-log-marker-order-2026-11-29.md`

---

## Problem

`node ravintio-zero/scripts/build-log-mark.mjs` appends each marker line before the `## Summary` heading. Once the log holds a P3 or P4 block, the lines of a P2 unit sit under the last block. In step 4, the agent wrote the P2 markers while the P2 block was open and later found them under P4. The agent moved them by hand.

## Suggested Action

Write each marker line at the end of the open phase block, which is the last `### P{n}:` block with no `Complete: P{n}` line. Fall back to the current rule when no block is open. Add a test with a log that holds a closed P1 block and an open P2 block.

## Why Deferred

The fix changes a script that step 4 does not own.
