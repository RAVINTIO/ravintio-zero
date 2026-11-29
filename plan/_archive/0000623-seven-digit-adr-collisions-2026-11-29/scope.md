---
title: "Scope - ID collisions accept seven-digit ADR ids"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - ID collisions accept seven-digit ADR ids

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000623-seven-digit-adr-collisions
**Version:** 0.167.0

## In Scope

- A four-to-seven-digit ADR pattern and width-keeping renames in `id-collisions.mjs` in both trees.
- Regression tests for seven-digit and mixed-width ADRs in both test trees.
- A sentence in `roadmap-standards.md` and `docs/architecture-overview.md` about the accepted widths.

## Out of Scope

- The backlog entry id pattern, which already holds seven digits.
- Any change to `shared-files.mjs` and `merge-queue.mjs`.

## Deferred

Nothing deferred.
