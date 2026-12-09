---
title: "Backlog Entry: 0000865 - P2 logs a Suite output line so P3 reuses the run"
summary: "P3 ran the full suite again because the P2 log held no Suite output line."
status: "open"
priority: "low"
theme: "suite-reuse"
---
# Backlog Entry: 0000865 - P2 logs a Suite output line so P3 reuses the run

**Source feature:** 0000842-docs-current-guards-cover-writes

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

---

## Problem

Step 22 ran the full suite in P2 and again in a clean clone in P3. `suite-reuse.mjs check` needs a `Suite output:` line in the build log, and the P2 log had none. The second run cost about 30 minutes. The retrospective is `plan/retrospectives/0000842-docs-current-guards-cover-writes-2026-12-09.md`.

## Suggested Action

Make the implement skill append `Suite output: {path}` when it starts the P2 full run.

## Why Deferred

The change edits the implement skill and its checks, so it needs its own step.
