---
title: "Backlog Entry: 0000673 - Build log template omits the phase close rules"
summary: "The build log template does not show the Complete line or the wall clock rule, so a log fails the check on first run."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000673 - Build log template omits the phase close rules

**Source feature:** 0000616-queue-resolves-living-docs

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

`build-log-check.mjs` fails a closed phase block that has no `Complete: P{n}` line. It also fails a wall clock that differs from the Start to End time by more than one minute. The build log template shows neither rule. Step 3 of initiative 0000613 hit both findings at ship and fixed them by hand.

## Suggested Action

Add a comment to `ravintio-zero/templates/build-log.template.md` that names both rules. A test can read the template and expect both names.

## Why Deferred

Found while shipping 0000616. The fix touches the build log template, which this step does not own.

## Source retrospective

`plan/retrospectives/0000616-queue-resolves-living-docs-2026-11-29.md`
