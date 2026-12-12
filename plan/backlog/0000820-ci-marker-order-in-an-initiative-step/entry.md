---
title: "Backlog Entry: 0000820 - Order the CI marker before the archive"
summary: "In an initiative step, the CI duration marker dirties the build log just before ship removes plan/current."
status: "open"
priority: "low"
theme: "ship"
---
# Backlog Entry: 0000820 - Order the CI marker before the archive

**Source feature:** 0000092-script-renders-the-tui-images (repo claude-code-launcher)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

An initiative step waits for CI before ship Step 4. The `ravintio-ship` skill says to append the `CI duration:` marker to the archived build log. No archive exists at that point. A step that appends the marker to `plan/current/build-log.md` leaves the file modified. The Step 4 command `git rm -r -q plan/current` then refuses. The build retrospective of 0000091 in the source repo records the same failure.

## Suggested Action

State the order for an initiative step in `ravintio-ship`. The step appends the marker and commits the build log before Step 4. A test reads that order in the skill.

## Why Deferred

The fix changes a pack skill, and the source run builds a script in another repo.
