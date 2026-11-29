---
title: "Scope - Queue refuses a step PR with plan/current"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Queue refuses a step PR with plan/current

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Version:** 0.153.0

## In Scope

- A head-tree check in `merge-queue.mjs run`, before the head checkout.
- A stop when the head holds a path under `plan/current/`.
- A stop when the head holds no `plan/_archive/{feature-id}-{date}/build-report.md`.
- A new test with three worlds, in both test trees.
- An archive build report in the fixture step branches of the existing queue suites.
- The roadmap standards text and `docs/dependency-graph.md`.

## Out of Scope

- Archiving the run. Ship owns that step.
- Changes to ship's archive step.
- A coordinator command that repairs an unarchived PR.

## Deferred

Nothing deferred.
