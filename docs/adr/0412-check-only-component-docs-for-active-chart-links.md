---
title: "ADR 0412: Check only component docs for active chart links"
summary: "The new CI check reads added lines under src/{component}/docs/ only."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0412 - Check only component docs for active chart links

**Skill:** [plan](../../src/ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000899-archived-chart-paths-and-activation
**Component:** ravintio-zero
**File:** `docs/adr/0412-check-only-component-docs-for-active-chart-links.md`
**Date:** 2026-12-15

## Context

A migration proposal can cite `plan/current-initiative/initiative.md`. Delivery moves that folder, so the link goes stale. Entry 0000835 asks for a check on files under `src/`. In this repo, the pack source under `src/` names that path in code and rule text.

## Decision

The check fails a pull request that adds `plan/current-initiative` to a file under `src/{component}/docs/`. Proposals live there.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| All of `src/` | Matches the entry text | Fails every pack change that names the path | The check would block correct work |
| `docs/migrations/` only | Narrowest | Misses other component docs | Stale links also occur there |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Adds one script and one CI step |

## Consequences

**Positive:**
- A stale link fails before merge.

**Negative:**
- A source comment that cites the chart passes the check.

**Risks:**
- A component doc that must name the active chart fails and needs new wording.

## Related ADRs

- None

## Supersedes

- None

## Superseded By

- None
