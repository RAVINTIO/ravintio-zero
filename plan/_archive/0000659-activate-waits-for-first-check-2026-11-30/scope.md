---
title: "Scope - Activation waits for the first CI check"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Activation waits for the first CI check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Version:** 0.177.0

## In Scope

- `initiative-activate.mjs` polls for a first check on the activation PR before it watches.
- The script stops with `I-B Activate: Blocked:` and completes nothing if no check appears before the limit.
- Two environment variables set the limit and the poll gap.
- Tests for the wait and the block, and pin updates in two existing suites.
- The `coord-activate-command` rule and the architecture overview describe the change.
- Both pack trees carry each change.

## Out of Scope

- A change to the driver, the queue, or the step watch.
- A change to how the script reports a failed check.

## Deferred

- Name a GitHub Actions billing failure in the activate, step, and queue messages. It blocks nothing and sits in backlog entry 0000687.
