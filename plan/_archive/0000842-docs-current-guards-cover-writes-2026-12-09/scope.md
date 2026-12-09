---
title: "Scope - Docs stay current and guards cover step writes"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.211.0"
---
# Scope - Docs stay current and guards cover step writes

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Version:** 0.211.0

> All three sections must be present. If "Deferred" is empty, state "Nothing deferred."

## In Scope

- The about page fields, the registry and graph triggers, the paragraph limit, and the history words rule.
- The rewrite of `docs/architecture-overview.md` and the dependency graph pass.
- The delivery docs check, the archive commit check, and the literal path text.
- The docs unit RED rule and the build log check for it.
- The `gate-write` worktree rule for a step session, with the routes listed in the execution plan.

## Out of Scope

- Any change that lets through a write that `gate-write` refuses today.
- A check for `cp`, `mv`, `dd`, or a script that writes. The tokenizer never read them.
- A paragraph limit for a doc other than the architecture overview.
- A new package.

## Deferred

Nothing deferred.
