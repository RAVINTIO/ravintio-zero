---
title: "Scope - Stop lines and the step lifecycle"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Stop lines and the step lifecycle

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Version:** 0.213.0

## In Scope

- A `Resolved:` line with an optional list marker, time, and prefix clears a stop in `step-stops.mjs` and `initiative-status.mjs`.
- The driver stops a step session at its `result` event and stops the leftover child processes of that session.
- The status script prints one line for a step whose log ends on a `result` event while its `running` file stays.
- The validate skill names a bounded wait for a detached suite.
- The watcher relays a phase event once for each step and phase.
- The heartbeat names a suite that runs in the step worktree.

## Out of Scope

- Relaxing any `Blocked:` or `Question:` rule.
- Changes to the merge queue or its exit codes.
- Console page changes. The page shows the new status set with no edit.

## Deferred

- Nothing deferred.
