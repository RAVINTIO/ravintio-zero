---
title: "Scope - Marker script inserts inside the phase block"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Marker script inserts inside the phase block

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Version:** 0.168.0

## In Scope

- `build-log-mark.mjs` inserts a marker above the `---` line that precedes `## Summary`.
- One new test in both test trees.
- One ADR and the living docs that name the marker position.

## Out of Scope

- Changes to `build-log-check.mjs`.
- Changes to the Rule 7 `Done:` field order. Step 33 owns that.
- Any other marker kind.

## Deferred

Nothing deferred.
