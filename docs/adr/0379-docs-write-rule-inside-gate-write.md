---
title: "ADR 0379: The docs write rule lives in gate-write"
summary: "gate-write refuses a doc with no manifest, so no tool needs new hook wiring."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0379 - The docs write rule lives in gate-write

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000644-governed-living-docs
**Component:** ravintio-zero
**File:** `docs/adr/0379-docs-write-rule-inside-gate-write.md`
**Date:** 2026-12-04

## Context

A write to a doc with no manifest must fail. `gate-write` already reads the write targets of each tool, including shell redirects and patches.

## Decision

`gate-write.mjs` checks each target under `docs/` for a manifest before it applies the permitted paths. It asks `docs-rules.mjs` for the manifest path. The rule adds a block and removes none.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A separate hook | One job for each hook | New wiring in two setup scripts and two tools, and a second target parser | The cost buys no new behaviour |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `gate-write` gains one rule |

## Consequences

**Positive:**
- Claude Code and Codex get the rule with no new settings.

**Negative:**
- `gate-write` now imports a second shared module.

**Risks:**
- A shell write that `gate-write` cannot read passes here too. The check catches it at commit.

## Related ADRs

- ADR-0378 - depends-on
