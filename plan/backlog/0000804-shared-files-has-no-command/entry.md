---
title: "Backlog Entry: 0000804 - shared-files.mjs has no command line"
summary: "I-D Advance tells a step to resolve shared files with a script that a direct run cannot use."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000804 - shared-files.mjs has no command line

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Rule `rm-advance-mergeable` in `ravintio-zero/standards/roadmap-standards.md` says to resolve shared files with `shared-files.mjs`. The script exports functions and reads no command line, so a direct run does nothing.

## Suggested Action

Add a command line that resolves the shared files of a merge in progress, as `id-collisions.mjs` does for ids.

## Why Deferred

No entry of step 15 covers the shared file conflicts.
