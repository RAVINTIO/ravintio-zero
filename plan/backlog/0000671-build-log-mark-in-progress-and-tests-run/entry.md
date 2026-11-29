---
title: "Backlog Entry: 0000671 - build-log-mark writes In progress and Tests run lines"
summary: "build-log-mark.mjs cannot write In progress or Tests run lines, so a step types them by hand and can place them out of order."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000671 - build-log-mark writes In progress and Tests run lines

**Source feature:** 0000629-pin-update-marker

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

`ravintio-zero/scripts/build-log-mark.mjs` writes `RED:`, `GREEN:`, and `Done:` lines before the `## Summary` heading. It refuses `In progress:` and `Tests run:`. A step types those lines by hand into the phase block. A hand-typed `Done:` line then sat above its script-written `RED:` line, and `build-log-check.mjs` failed ship (retrospective `plan/retrospectives/0000629-pin-update-marker-2026-11-29.md`).

## Suggested Action

Add `In progress` and `Tests run` kinds to `build-log-mark.mjs`, so the script writes every marker in one place and in order. Cover them in `test-0000575-req-001-marker-script.sh`.

## Why Deferred

The change edits a script and its test. It needs its own design.
