---
title: "Scope - Restarted step refreshes a stale worktree"
summary: "In, out, and deferred scope of step 9."
status: "active"
version: "0.1.0"
---
# Scope - Restarted step refreshes a stale worktree

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Version:** 0.163.0

## In Scope

- A fast-forward of a reused step worktree in `initiative-run.mjs`.
- An auto-ready for an open, green, archived step PR in `initiative-run.mjs`.
- A watcher that reads only a running step's own build log in `initiative-watch.mjs`.
- Regression tests in both test trees, and the roadmap standard text for the three rules.

## Out of Scope

- A change to `merge-queue.mjs`.
- A change to the resume cap of two.
- The ready-reply rule that step 35 files from the queue item `ready-reply-needs-ready-file`.

## Deferred

- The queue wait on a stale check. Entry 0000678 holds it, and it blocks nothing in this step.
