---
title: "Scope - P0 writes the sentinel in its own call"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - P0 writes the sentinel in its own call

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000631-sentinel-own-call
**Version:** 0.156.0

## In Scope

- One sentence in rule `p0-start-sentinel` of `orchestrator-p0-start-actions.md`, in both skill trees.
- One regression test, in both test trees.
- One sentence in `docs/architecture-overview.md`, one ADR, one row in `docs/decisions-index.md`, and a change log note.

## Out of Scope

- A change to the `gate-write` hook.
- A change to the order of the start actions.
- The design-first order of P0 writes. Entry 0000588 covers it in step 19.

## Deferred

Nothing deferred.
