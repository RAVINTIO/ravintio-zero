---
title: "ADR 0401: Reservation reads sibling worktree counters"
summary: "reserve-id.mjs starts a block above the same counter in the other worktrees of the repo, so that two unmerged sessions never take one id."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0401 - Reservation reads sibling worktree counters

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Component:** ravintio-zero
**File:** `docs/adr/0401-reservation-reads-sibling-worktree-counters.md`
**Date:** 2026-12-13

## Context

ADR-0383 makes a reservation start above the counter on the initiative branch on `origin`. That value covers merged steps only. On 2026-12-09, a session in the main tree and step 21 each took id 0000856. The counter of each tree sat below the other.

## Decision

`reserve-id.mjs` also reads the same counter file in every other worktree of the repo. It lists them with `git worktree list --porcelain`. The block starts at the highest of the local counter, the base counter, and the sibling counters.

The script reads only a regular file of at most 64 bytes that holds a number. It skips anything else with a warning. It never writes to a sibling tree. A repo with one worktree behaves as before.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One shared counter under `RAVINTIO_INITIATIVE_ROOT` | One source of truth | A step writes outside its worktree, and the value never reaches a commit | ADR-0383 rejected it |
| A slug check alone | Catches a repeated entry | Misses two different entries with one id | It does not stop the id clash |
| Read each sibling branch with `git show` | No path read | Misses an uncommitted counter bump | A reservation changes the file before any commit |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | A reservation reads the counter file of each sibling worktree |

## Consequences

**Positive:**
- Two unmerged sessions in sibling worktrees never reserve one id.

**Negative:**
- A reservation reads a small file in each sibling tree.

**Risks:**
- A sibling counter far ahead of the local one skips ids. The script ignores a value that does not fit the local width.

## Related ADRs

- ADR-0383 - extends: it reads the base counter
- ADR-0312 - related-to: it renumbers the collisions that remain
