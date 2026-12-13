---
title: "ADR 0403: A restart commits tracked changes before the tip merge"
summary: "The driver commits uncommitted tracked changes of a step worktree before it merges the initiative tip."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0403 - A restart commits tracked changes before the tip merge

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Component:** ravintio-zero
**File:** `docs/adr/0403-restart-commits-tracked-changes-first.md`
**Date:** 2026-12-13

## Context

`coordinator-merge.mjs` exits 1 when the worktree holds uncommitted tracked changes. A step that stopped with such changes now ends its restart with a `Blocked:` line. Before 0000740, the step resumed with the changes in place.

## Decision

The driver commits uncommitted tracked changes with the subject `{feature-id}: Save step changes before the restart merge`. It then runs the merge. It prints a saved line. `coordinator-merge.mjs` keeps its refusal.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Skip the merge and print a line | No new commit | The step stays behind the tip | The step then runs on old scripts |
| Stash the changes | No commit | The stash stack is shared across worktrees | A concurrent session could pop it |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `initiative-run.mjs` gains one commit step in `mergeTip` |

## Consequences

**Positive:**
- A restart keeps every tracked change and merges the tip.

**Negative:**
- The step branch holds one extra commit.

**Risks:**
- The commit may hold a half-finished edit. The step reviews it on resume.

## Related ADRs

- ADR-0401 - related-to

## Supersedes

- None

## Superseded By

- None
