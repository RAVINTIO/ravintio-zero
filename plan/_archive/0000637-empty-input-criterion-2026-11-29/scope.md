---
title: "Scope - Empty-input prompt in the requirement template"
summary: "Defines what this step changes and what it leaves alone."
status: "active"
version: "0.1.0"
---
# Scope - Empty-input prompt in the requirement template

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000637-empty-input-criterion
**Version:** 0.172.0

## In Scope

- One prompt line in `ravintio-zero/templates/requirement.template.md`, mirrored to `src/ravintio-zero/templates/requirement.template.md`.
- One test, `test-0000637-req-001-empty-input-prompt.sh`, in both test trees.
- One sentence in `docs/architecture-overview.md` that names the prompt.

## Out of Scope

- Changes to the plan skill text, other templates, and hooks.
- A check that a requirement file holds an empty-input criterion.

## Deferred

Nothing deferred.
