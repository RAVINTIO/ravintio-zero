---
title: "Backlog Entry: 0000775 - The status view does not show a recorded stop"
summary: "The status script and the watcher read the build log only, so they miss a stop that the driver holds in its record file."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000775 - The status view does not show a recorded stop

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P2

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-05

---

## Problem

The driver keeps a stop in `plan/.initiative-logs/step-{n}.stop.json` after a step rewrites its line. `initiative-status.mjs`, `initiative-pause.mjs`, and the console read the build log only. They show no live stop for that step.

## Suggested Action

Let the status reader load the record through `step-stops.mjs` and list its line as a live stop. A suite checks a record with a rewritten log.

## Why Deferred

The scope of feature 0000737 covers the driver only.
