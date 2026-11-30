---
title: "Scope - Route a human approval to a stopped step"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Route a human approval to a stopped step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Version:** 0.177.0

## In Scope

- A section in `roadmap-standards.md` with the rule `rm-approval-route`. It names the route and the one commit.
- A sentence in the `rm-ini-stops` rule of the initiative skill that forbids an uncommitted approval.
- A test that pins both rules, in both pack trees.
- Backlog entry 0000686, filed by the queue item `watcher-missed-phase-events`.

## Out of Scope

- A script that commits the approval. The coordinator runs plain git.
- The worktree fast-forward before a restart (0000599).
- The watcher fix (0000686).
- A change to the Claude Code auto mode classifier.

## Deferred

Nothing deferred.
