---
title: "Domain Glossary - Restarted step refreshes a stale worktree"
summary: "Terms used in step 9."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Restarted step refreshes a stale worktree

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Version:** 0.163.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Step worktree | The folder `plan/.initiative-worktrees/step-{n}`, where one step session runs on its feature branch. | worktree | ravintio-zero |
| Initiative ref | The fetched tip of the initiative branch that the driver cuts step branches from. | none | ravintio-zero |
| Ready file | The control file `ready` that holds the PR number of a finished step. The queue merges a step that has one. | `ready` | ravintio-zero |
| Auto-ready | The driver writes the ready file itself for a green, archived PR. | none | ravintio-zero |
| Heartbeat | The periodic watcher line that names a running step, its phase, and its last change. | none | ravintio-zero |
