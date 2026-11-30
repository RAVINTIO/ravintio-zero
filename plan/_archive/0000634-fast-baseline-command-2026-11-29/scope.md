---
title: "Scope - Fast baseline command"
summary: "Boundaries of the baselineCommand key and its script."
status: "active"
version: "0.1.0"
---
# Scope - Fast baseline command

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Version:** 0.172.0

## In Scope

- The optional `baselineCommand` key in `product.yml`.
- `baseline-command.mjs`, which prints the command.
- Text in the P0 start actions, the implement skill, the validate skill, and the testing standard.
- The product template and a test in both trees.

## Out of Scope

- A fast command for this repo. The pack suite stays its own baseline.
- A change to `clean-clone-test.mjs`.
- Support for several named commands.

## Deferred

Nothing deferred.
