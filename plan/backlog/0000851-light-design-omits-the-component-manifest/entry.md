---
title: "Backlog Entry: 0000851 - Light design omits the component manifest for a version bump"
summary: "A light design for a docs-only step lists no component manifest, so gate-write blocks the version bump."
status: "open"
priority: "low"
theme: "workflow"
---
# Backlog Entry: 0000851 - Light design omits the component manifest for a version bump

**Source feature:** ccl 0000101-fix-the-stale-chart-link

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-07

---

## Problem

In step 3 of ccl initiative 0000096, P0 wrote `design.md` with Component Paths `src/projects/docs/` and `plan/`. P2 then raised the component version in `src/projects/component.yml`. The `gate-write` hook blocked that edit until the design listed the file. The step changed the design after its confirmation.

## Suggested Action

Tell P0 to list the component manifest in Component Paths when the step bumps a component version. The light-discovery reference or the design template could carry the line. The check is that a light design for a docs-only step passes `gate-write` for the manifest edit with no later design change.

## Why Deferred

The fix changes pack text, and the step runs in the ccl repo. The gap cost one design edit and no stop.
