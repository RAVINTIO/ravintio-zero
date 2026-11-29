---
title: "Scope - Name the monitor expiry and re-arm"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Name the monitor expiry and re-arm

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Version:** 0.162.0

## In Scope

- One sub-bullet under rule `p0-start-baseline` of `orchestrator-p0-start-actions.md`, in both skill trees.
- One sub-bullet under rule `orc-p3-fast-suite-wait` of the validate skill, in both skill trees.
- One regression test, in both test trees.
- One sentence in `docs/architecture-overview.md`, one ADR, one row in `docs/decisions-index.md`, and a change log note.

## Out of Scope

- A change to the Monitor tool or to any script.
- A change to the 7200000 timeout.

## Deferred

Nothing deferred.
