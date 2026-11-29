---
title: "ADR 0361: Driver queues a green archived step PR"
summary: "The driver writes the ready file for an open, green, archived step PR when the step session ended without one."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000622-restart-refreshes-stale-worktree"
---
# ADR-0361 - Driver queues a green archived step PR

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Component:** ravintio-zero
**File:** `docs/adr/0361-driver-queues-green-archived-pr.md`
**Date:** 2026-11-29T20:23:53Z

## Context

On 2026-11-29 step 2 of initiative 0000613 finished ship for PR #270 with green CI. Its session never wrote the `ready` file. The driver resumed it twice and then stopped all new starts. The run stood still for about five hours until the coordinator wrote the file.

## Decision

When a step session ends with no `ready` file, the driver looks up the open PR of the step branch with `gh pr list --json`. It writes `ready` itself if three things hold. The PR base is the initiative branch. The PR lists at least one check and every check passed. No PR file sits under `plan/current/`. The driver prints one line with the step, the PR, and the reason.

- The driver passes the branch to `gh` as an argument and never to a shell.
- The merge queue keeps its own title, archive, and CI checks before it merges.
- Any other case keeps the resume rule and the cap of two.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Make the step session always write `ready` | No driver change | A session can still end early, as step 2 did | It fixes the symptom the driver already sees |
| Let the coordinator write `ready` | No code | The run waits for a human | It caused the five-hour stop |
| Queue any open PR with no check | Faster | A PR that fails CI could reach the queue | The queue would carry the risk |

## Consequences

- Positive: a finished step reaches the queue with no human action.
- Positive: the resume cap stops only a step that has not finished.
- Negative: the driver now trusts the check list that `gh` returns.
- Negative: `gh` lists at most 100 files, so the queue `checkArchived` stays the final guard.
