---
title: "ADR 0363: Marker inside the phase block"
summary: "build-log-mark.mjs inserts each marker above the divider that precedes the Summary heading."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000630-marker-insert-position"
---
# ADR-0363 - Marker inside the phase block

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Component:** ravintio-zero
**File:** `docs/adr/0363-marker-inside-phase-block.md`.
**Date:** 2026-11-29

## Context

ADR-0348 puts each marker line before the `## Summary` heading. A log from the template has a `---` divider before that heading. The line therefore lands after the divider and outside the newest phase block. A later insert that anchors on `---` plus `## Summary` finds no match and writes nothing.

## Decision

`build-log-mark.mjs` inserts each marker above the `---` line that precedes `## Summary`. Blank lines between the divider and the heading do not stop the match. A heading with no divider before it keeps the old position. A log with no heading keeps the append at the end.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Make later inserts anchor on the last marker | No change to the script | Every caller changes, and the silent miss stays possible | The script owns the position |
| Insert after the last line of the newest phase block | Exact | The script must parse every block table | More code for the same result |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `build-log-mark.mjs` changes its insert position. `build-log-check.mjs` is unchanged. |

## Consequences

**Positive:**
- A marker line stays in the newest phase block.
- A later anchor on `---` plus `## Summary` finds its match.

**Negative:**
- A log that already holds markers below the divider has lines in two places.

**Risks:**
- A caller that relies on the old position breaks. The search found none.

## Related ADRs

- ADR-0348 - extends

## Supersedes

- None.

## Superseded By

- None.
