---
title: "Scope - Ship archive writes literal git add paths"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Ship archive writes literal git add paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000636-ship-literal-add-paths
**Version:** 0.172.0

## In Scope

- One sub-bullet under rule `shp-archive-git-add` of the ship skill, in both skill trees.
- One regression test, in both test trees.
- One sentence in `docs/architecture-overview.md` and a change log note.

## Out of Scope

- A change to the `block-forced-add` hook.
- A change to any other ship step or to the stage-by-path rules.

## Deferred

Nothing deferred.
