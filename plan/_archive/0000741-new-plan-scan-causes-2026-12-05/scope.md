---
title: "Scope - New plan scan causes"
summary: "In, out, and deferred scope of step 8."
status: "active"
version: "0.1.0"
---
# Scope - New plan scan causes

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Version:** 0.190.0

## In Scope

- Three causes in `ravintio-plan/references/test-impact-causes.md`, in both pack trees.
- A scan cap of 25 lines in the ten suites that cap it at 22, in both trees.
- One regression suite, `test-0000741-req-001-003-new-scan-causes.sh`, in both test trees.
- The scan text in `docs/architecture-overview.md`.

## Out of Scope

- A shared helper for the scan cap (backlog entry 0000666).
- A change to a hook or to `ravintio-plan/SKILL.md`.

## Deferred

Nothing deferred.
