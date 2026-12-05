---
title: "ADR 0382: Reserve ids above the base counter"
summary: "In an active initiative, reserve-id.mjs starts a block at the higher of the local counter and the counter on the initiative branch on origin."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0382 - Reserve ids above the base counter

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000738-reserve-ids-against-base
**Component:** ravintio-zero
**File:** `docs/adr/0382-reserve-ids-above-the-base-counter.md`
**Date:** 2026-12-05

## Context

Each step worktree holds the counter value that its branch started with. Merged sibling steps raise the counter on the initiative branch. A step then reserves an id that another step spent.

## Decision

If the repo of the counter file holds an active initiative, `reserve-id.mjs` reads the counter on that branch on `origin`. The block starts at the higher of the two values. The script reads the tip with `git ls-remote`. It downloads the objects without writing a ref or `FETCH_HEAD`. If it can't read `origin`, it warns and uses the local counter.

The script runs git from the root of the repo, which must hold a `.git` entry. It sets `safe.bareRepository=explicit` and `protocol.ext.allow=never`. A tracked folder that poses as a bare repository then supplies no configuration.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One shared counter under `RAVINTIO_INITIATIVE_ROOT` | Also covers two unmerged steps | A step writes outside its worktree, and the value never reaches a commit | The chart chose the base read |
| Fast-forward the worktree before each reservation | No new read path | Changes the step branch in the middle of its work | A reservation must not move a branch |
| Read the local `origin/` ref with no network call | Fast | The ref is stale until someone fetches | It repeats the fault |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | A reservation in an active initiative contacts `origin` |

## Consequences

**Positive:**
- A step gets an id that no merged step holds.

**Negative:**
- A reservation in an active initiative waits for the network.

**Risks:**
- Two unmerged steps can still reserve one id.
- The read honours the `.git/config` of the repo. A copied folder with a hostile config can run commands.

## Related ADRs

- ADR-0312 - related-to: it renumbers the collisions that remain
