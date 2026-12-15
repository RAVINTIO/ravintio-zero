---
title: "Scope - Prose check friction"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Prose check friction

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Version:** 0.224.0

## In Scope

- A pre-commit prose check sentence in the orchestrator, plan, implement, validate, and ship text, with a suite.
- The fenced `Decision applied` line in the P0 start actions, with a suite that runs check 9 and the prose check.
- A fork wording rule and a state-source rule in the Chart-time decisions section of `roadmap-standards.md`.
- One sentence-length function and one passive function in `prose-rules.mjs`, which `docs-rules.mjs` imports, with a fixture suite.
- ADR-0410 for the shared functions.
- The living docs that the changed files trigger.

## Out of Scope

- A prose check that skips a `Decision applied` line, because it widens a check.
- A match on a row id in check 9.
- Any change that lets either check pass a sentence that it blocks today.
- Any growth of a `SKILL.md` past the line cap.
- Any prose baseline count that rises.

## Deferred

Nothing deferred.
