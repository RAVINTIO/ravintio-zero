---
title: "Scope - Chart checks"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Chart checks

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000898-chart-checks
**Version:** 0.219.0

## In Scope

- Add the rule `rm-decisions-path-check` to Chart-time decisions.
- Add the rule `rm-chart-binding-check` to I-A Chart.
- Add the rule `rm-dependency-module-check` to Chart-time dependency approval.
- Add the rule `rm-lanes-doc-globs` to Chart-time lanes.
- Edit `roadmap-standards.md` in `src/ravintio-zero/` and `ravintio-zero/`.
- Add one suite that pins the four rules, in both test trees.
- Update the living doc `docs/how-zero-works.md` and its trace fixture.
- Write ADR 0407 and update `docs/decisions-index.md`.

## Out of Scope

- A queue change that resolves a list conflict in a doc.
- Any script or hook change.
- Any edit to a `SKILL.md`.

## Deferred

Nothing deferred.
