---
title: "Scope - Docs pass and validate order"
summary: "Boundaries for the docs pass order, the security review order, and the reuse check."
status: "active"
version: "0.1.0"
---
# Scope - Docs pass and validate order

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Version:** 0.218.0

## In Scope

- The docs edit pass, `docs-check.mjs check`, and doc suites run before the P2 full suite.
- The P3 docs edit pass and the security review run before a full run or a reuse check.
- `suite-reuse.mjs` reads the final summary block, refuses runner changes, and ignores local git settings.
- The implement and validate skills pass the suite command in single quotes.

## Out of Scope

- The P0 baseline rule, which also passes `sh -c "{command}"`.
- Any widening of a guard or a check.
- The prose check rules.

## Deferred

Nothing deferred.
