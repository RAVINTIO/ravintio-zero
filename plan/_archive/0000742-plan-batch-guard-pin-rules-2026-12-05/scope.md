---
title: "Scope - Plan rules for batches, guard bypasses, and pins"
summary: "In, out, and deferred scope of step 9."
status: "active"
version: "0.1.0"
---
# Scope - Plan rules for batches, guard bypasses, and pins

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Version:** 0.195.0

## In Scope

- A new reference `ravintio-plan/references/plan-rules.md`, in both pack trees.
- One Pack Index row in `ravintio-plan/SKILL.md`.
- A `## Bypass forms` section in `requirement.template.md`.
- One regression suite, `test-0000742-req-001-003-plan-rules.sh`, in both test trees.
- The plan text in `docs/architecture-overview.md`.

## Out of Scope

- A `consistency-check.mjs` warning for inline units, because the concurrency table does not record which units run inline.
- A change to a hook or to `_version-policy.md`.

## Deferred

Nothing deferred.
