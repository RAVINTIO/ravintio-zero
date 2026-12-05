---
title: "Backlog Entry: 0000754 - The watcher stops if a build log moves during a read"
summary: "The watcher checks that a build log exists, then reads it. A move between the two calls throws ENOENT and ends the watcher."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000754 - The watcher stops if a build log moves during a read

**Source feature:** 0000735-watcher-relays-every-event

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-zero/scripts/initiative-watch.mjs` checks that a build log exists, then reads it and reads its time. Ship can move the log between those calls. The call then throws `ENOENT`. The watcher catches only its own stop error, so it ends with a stack trace. A review found this by reading the code. Nobody has reproduced it.

## Suggested Action

Treat a missing file during a read as a log that does not exist on this pass. Add a test for it.

## Why Deferred

The fault predates this change and sits outside the two requirements.
