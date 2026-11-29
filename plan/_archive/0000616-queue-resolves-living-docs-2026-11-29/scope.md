---
title: "Scope - Queue resolves living doc conflicts"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Queue resolves living doc conflicts

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Version:** 0.163.0

## In Scope

- Resolve conflicts in `docs/component-registry.md` and `docs/dependency-graph.md` as the queue does for `docs/decisions-index.md`.
- Resolve conflicts in a component doc at `src/{id}/docs/*.md` by the same rule.
- Cover each new path with a test in both test trees.
- Update the roadmap standards and the architecture overview to name the new paths.

## Out of Scope

- ADR renumbering. It ships in 0000485.
- Any hunk that is not a `Last updated:` line or added table rows.
- Any hook change.

## Deferred

Nothing deferred.
