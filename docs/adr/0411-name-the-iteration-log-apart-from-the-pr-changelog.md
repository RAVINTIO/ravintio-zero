---
title: "ADR 0411: Name the iteration log apart from the PR changelog"
summary: "The iteration log takes an -iteration suffix, so ship no longer overwrites it."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0411 - Name the iteration log apart from the PR changelog

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Component:** ravintio-zero
**File:** `docs/adr/0411-name-the-iteration-log-apart-from-the-pr-changelog.md`
**Date:** 2026-12-15

## Context

The implement phase and ship both write `plan/changelog/{feature-id}-{date}.md`. If both writes fall on one date, ship replaces the iteration log.

## Decision

The iteration log path is `plan/changelog/{feature-id}-{date}-iteration.md`. The PR changelog keeps its path.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A separate folder | Clear split | The pre-push check reads `plan/changelog/` | It needs a hook change |
| Rename the PR changelog | Keeps the older log name | Many rules and checks read it | It touches more files |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The implement rule and the iteration log guide change |

## Consequences

**Positive:**
- Both records survive ship.

**Negative:**
- Records from earlier runs keep the old name.

**Risks:**
- A consumer script that reads the old name misses the log.

## Related ADRs

- None.

## Supersedes

- None.

## Superseded By

- None.
