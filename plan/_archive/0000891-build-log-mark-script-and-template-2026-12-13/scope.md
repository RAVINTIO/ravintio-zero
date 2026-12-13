---
title: "Scope - Build log mark script and template"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Build log mark script and template

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Version:** 0.213.0

## In Scope

- `build-log-mark.mjs` writes each marker at the end of the open phase block.
- `build-log-mark.mjs` writes the kinds `In progress`, `Tests run`, and `Rework`.
- `build-log-mark.mjs` closes a phase block with `Close P{n}`.
- The build log template names the `Complete:` line rule and the wall clock rule.
- The implement skill states the exact `RED:` and `GREEN:` form and the end of P2 check.
- Each change lands in `src/ravintio-zero/` and `ravintio-zero/`.

## Out of Scope

- Any change to the rules of `build-log-check.mjs`.
- A `Pin update` kind in the mark script.
- Any widening of a guard.

## Deferred

Nothing deferred.
