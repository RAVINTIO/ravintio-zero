---
title: "Scope - Cleanup keeps worktrees with unsaved work"
summary: "In, out, and deferred scope of step 5."
status: "active"
version: "0.1.0"
---
# Scope - Cleanup keeps worktrees with unsaved work

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Version:** 0.162.0

## In Scope

- Replace `git worktree remove --force` in `initiative-cleanup.mjs` with a checked removal, in both pack trees.
- Two regression tests, one for each requirement, in both test trees.
- The `rm-delivery-cleanup` rule in `roadmap-standards.md` and the delivery line in `docs/architecture-overview.md`.

## Out of Scope

- Moving the logs and control folders, queue reporting, and the lock check.
- A change to the initiative skill text, because its final report already relays each `Kept:` line.

## Deferred

Nothing deferred.
