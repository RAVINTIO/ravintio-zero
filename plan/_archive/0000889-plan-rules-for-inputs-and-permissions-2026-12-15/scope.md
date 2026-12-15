---
title: "Scope - Plan rules for inputs and permissions"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Plan rules for inputs and permissions

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Version:** 0.217.0

## In Scope

- Add `plan-state-reset` and `plan-input-sample` to `plan-rules.md`.
- Add `plan-permission-exclusions` and `plan-contained-process-cases` to `plan-rules.md`.
- Add `plan-living-docs-triggers` and `plan-test-impact-unit` to `plan-rules.md`.
- Reword the Pack Index row for `plan-rules.md` in the plan `SKILL.md`, with no new line.
- Edit both trees: `src/ravintio-zero/` and `ravintio-zero/`.
- Add one suite that pins the six rules, in both test trees.
- Update `docs/architecture-overview.md` and `docs/how-zero-works.md`, and record the trace fixture in both trees.

## Out of Scope

- A change to the plan scan section or its 25-line cap.
- A change to the P2 pre-flight rule or to any guard or hook.
- A new skill file or a new ADR. The six rules follow the existing rule file pattern.

## Deferred

Nothing deferred.
