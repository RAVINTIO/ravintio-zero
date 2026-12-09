---
title: "Backlog Entry: 0000857 - Phase wall clock from markers"
summary: "The agent types the Wall clock row of each build-log phase block by hand, and build-log-check.mjs rejects the guess."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000857 - Phase wall clock from markers

**Source feature:** 0000108-enter-brings-a-live-session-forward (claude-code-launcher, initiative 0000102 step 1)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

---

## Problem

Each phase skill tells the agent to fill the `Wall clock` row of its build-log block in whole minutes. The agent estimates the number. `build-log-check.mjs` then fails P1, P3, and P4 because the estimate differs from the Start and End times by more than one minute. A phase that takes under a minute has no useful whole-minute value to guess.

## Suggested Action

Add a small mode to a pack script, such as `build-log-check.mjs --fix-wall-clock`, that rewrites each `Wall clock` row from its Start and End rows. The phase skills then name the command in place of a typed value.

## Why Deferred

The initiative step that found it has no pack scope. The step fixed its own log by hand.
