---
title: "Scope - Pin update marker needs no postmortem"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Pin update marker needs no postmortem

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000629-pin-update-marker
**Version:** 0.162.0

## In Scope

- A `Pin update:` check in `build-log-check.mjs` in both trees.
- Marker text in the governance standard, the exception-stops reference and the `build-log` template.
- One regression test in each test tree.

## Out of Scope

- The chart row text, which already names the marker.
- Any change to `Rework:` handling or to `workflow-metrics.mjs`.

## Deferred

Nothing deferred.
