---
title: "Scope - 0000738-reserve-ids-against-base"
summary: "What this step changes and what it leaves alone."
status: "active"
version: "0.1.0"
---
# Scope - 0000738-reserve-ids-against-base

**Feature:** 0000738-reserve-ids-against-base
**Version:** 0.190.0

## In Scope

- `reserve-id.mjs` takes the higher of the local counter and the counter on `origin/{initiative branch}`.
- A new test suite for the base counter.
- One rule in `roadmap-standards.md` and the docs that describe the counters.

## Out of Scope

- Ids that two unmerged steps reserve at the same time. `id-collisions.mjs` renumbers them at the base merge.
- The duplicate ADR in the claude-code-launcher repo.

## Deferred

Nothing deferred.
