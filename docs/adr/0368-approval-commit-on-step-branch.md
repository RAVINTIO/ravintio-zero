---
title: "ADR 0368: A human approval lands as a commit on the step branch"
summary: "The coordinator commits a human approval on the step's feat branch in its worktree before the restart."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000655-route-approval-to-stopped-step"
---
# ADR-0368 - A human approval lands as a commit on the step branch

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Component:** ravintio-zero
**File:** `docs/adr/0368-approval-commit-on-step-branch.md`
**Date:** 2026-11-30

## Context

A step stops when a fork needs a human approval. In a consumer repo, the coordinator first sent the approval as a PR into the initiative branch. The step reads its chart from its own worktree, and that worktree predates the PR, so the step never saw the approval.

The coordinator then wrote a `Resolved:` line into the step build log and left it uncommitted. The step tried to commit that line on resume. Claude Code auto mode refused, because the line came from another session. The step stopped again.

## Decision

The coordinator commits the approval on the step's `feat/` branch in the step worktree, before the restart. One commit holds the proposal status change and the `Resolved:` line. The step then finds a committed record and edits nothing. The human chart row for step 34 chose this route on 2026-11-28.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A PR into the initiative branch | Fits the normal coordinator flow | The step worktree never receives it | The step cannot see the approval |
| An uncommitted `Resolved:` line | No git work for the coordinator | Auto mode refuses the step that commits it | The step stops again |
| A new script that commits the approval | One tested path | Adds code for a two-command task | The coordinator can run plain git |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The roadmap standards and the initiative skill name the route |

## Consequences

**Positive:**
- The step finds a committed record and needs no edit of its own.
- Auto mode has no foreign uncommitted line to refuse.

**Negative:**
- The coordinator writes to a step worktree, which the hard limits otherwise keep off limits for edits.

**Risks:**
- A coordinator commits to the wrong branch. The rule names the branch `feat/{feature-id}`.

## Related ADRs

- ADR-0327 - related-to (the restart stop)

## Supersedes

- None
