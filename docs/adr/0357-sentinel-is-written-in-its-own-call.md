---
title: "ADR 0357: The sentinel is written in its own call"
summary: "The sentinel start action says to write the sentinel in a call of its own, before any plan artifact."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000631-sentinel-own-call"
---
# ADR-0357 - The sentinel is written in its own call

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000631-sentinel-own-call
**Component:** ravintio-zero
**File:** `docs/adr/0357-sentinel-is-written-in-its-own-call.md`
**Date:** 2026-11-29T10:50:00Z

## Context

The `gate-write` hook checks the sentinel before a command runs. A step wrote `plan/.orchestrator-active` and its P0 artifacts in one Bash command, so the hook blocked the whole command. The step lost one call.

## Decision

Add one sentence to rule `p0-start-sentinel` of Discovery Start Actions. It says to write the sentinel in a call of its own, before any `plan/` artifact.

- The entry named step 4, but the sentinel is step 6.
- The change adds text and leaves every existing line as it was.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Let `gate-write` pass a batched command | No agent rule needed | Widens a fail-closed guard | The pack never widens a guard for convenience |
| Reorder the start actions | None | The order is not the cause | The block depends on the call, not the step number |

## Consequences

- Positive: a step writes the sentinel first and loses no call.
- Positive: the rule names its reason, so a reader can check it.
- Negative: the rule adds one more sentence to a long list of start actions.
