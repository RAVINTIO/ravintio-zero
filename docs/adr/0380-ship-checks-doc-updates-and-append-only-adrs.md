---
title: "ADR 0380: Ship checks doc updates and append-only ADRs"
summary: "Ship compares the branch with its merge base to find stale docs and rewritten ADRs."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0380 - Ship checks doc updates and append-only ADRs

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Component:** ravintio-zero
**File:** `docs/adr/0380-ship-checks-doc-updates-and-append-only-adrs.md`
**Date:** 2026-12-04

## Context

A doc goes stale when the code changes and the doc does not. ADRs are append-only.

## Decision

- The `update_when` field holds path globs.
- `docs-check.mjs ship --base {ref}` reads the diff from the merge base with rename detection off. It fails a triggered doc that the run did not change.
- The same command fails an ADR of the base that the run deletes, renames, or rewrites. Frontmatter may change. New text goes after the old text under `## Revision`.
- The check runs at ship, not at commit, because the merge queue renumbers the ADRs of a branch.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Prose in `update_when` | Reads well | No script can match it | Ship must fail on its own |
| An append-only check at commit | Earlier | Blocks the renumbering of colliding ids | Ship sees the whole branch |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Ship gains one command |

## Consequences

**Positive:**
- A stale doc stops the run before the PR.

**Negative:**
- A glob that is too wide forces an edit that the doc does not need.

**Risks:**
- An agent can make an empty edit to pass.

## Related ADRs

- ADR-0378 - depends-on
