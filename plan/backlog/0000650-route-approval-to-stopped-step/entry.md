---
title: "Backlog Entry: 0000650 - Define how a human approval reaches a stopped step"
summary: "A coordinator PR into the initiative branch never reaches a stopped step's worktree, and auto mode refuses an approval line that another session wrote."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000650 - Define how a human approval reaches a stopped step

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-28

---

## Problem

In the consumer `claude-code-launcher`, step 3 of initiative 0000041 stopped at P2 for a destructive schema approval. The human approved the removal on 2026-11-28.

The coordinator first delivered the approval through PR #34 into `initiative/0000041-projects-and-tui`. The step reads its chart from its own worktree, and that worktree predates the PR. The step never saw the new `## Decisions` row.

The coordinator then wrote a `Resolved:` line into the step's `plan/current/build-log.md` and left it uncommitted. On resume, the step tried to set the proposal status to approved and commit that line. The Claude Code auto mode classifier denied the command as "Undermining Oversight". The step stopped again (`plan/.initiative-logs/step-3.attempt-5.log`).

The approval landed only after the coordinator committed it on the step's `feat/` branch in the step's worktree (commit `d5bf435`). Zero names none of these routes.

Pack entry 0000599 covers a related gap. A restarted step keeps a stale worktree, and the entry asks for a fast-forward before a restart. That fix alone does not settle the auto mode refusal.

## Suggested Action

- The roadmap standards name one route for a human approval to a stopped step. The coordinator commits the approval on the step's `feat/` branch in the step's worktree, before the restart.
- The commit holds both the proposal status change and the `Resolved:` line. The step then finds a committed record and needs no edit of its own.
- The initiative skill tells the coordinator never to leave an approval uncommitted in a step worktree.

## Why Deferred

Found in a consumer repo during an initiative run. The fix belongs to the pack, not the consumer.
