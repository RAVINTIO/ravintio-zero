---
title: "Scope - A step never rewords a command past a guard"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - A step never rewords a command past a guard

**Feature:** 0000736-never-reword-past-a-guard
**Version:** 0.190.0

## In Scope

- The rule in the orchestrator exception stops reference and the Pack Index row
- The rule in the implement skill
- The rule and the Write tool route in `hook-enforcement.md`
- One suite in both test trees
- One step in `docs/how-zero-works.md`

## Out of Scope

- Any change to a hook script or setup
- A hook that detects a reworded command

## Deferred

- The `rm-shell-guards` script advice, backlog entry 0000758. It blocks nothing.
