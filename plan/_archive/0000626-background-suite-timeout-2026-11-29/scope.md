---
title: "Scope - Background suite runs pass a long timeout"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Background suite runs pass a long timeout

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Version:** 0.153.0

## In Scope

- One sub-bullet under step 4 of `orchestrator-p0-start-actions.md` that names a background `timeout` of 7200000.
- One sentence in the `p3-clean-clone` rule of `ravintio-validate-and-accept/SKILL.md` that names the same `timeout`.
- Two regression tests, one per requirement, in both test trees.
- One sentence in the test scope paragraph of `docs/architecture-overview.md`.

## Out of Scope

- A change to `clean-clone-test.mjs`.
- A `timeout` for any other background command.
- A change to the driver or to CI timeouts.

## Deferred

Nothing deferred.
