---
title: "ADR 0401: Mark script writes every marker and closes phases"
summary: "build-log-mark.mjs writes each marker in the open phase block and closes a block, so a step types no build log line by hand."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0401 - Mark script writes every marker and closes phases

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Component:** ravintio-zero
**File:** `docs/adr/0401-mark-script-writes-every-marker-and-closes-phases.md`. The number is repo-wide, four digits, reserved with `node ravintio-zero/scripts/reserve-id.mjs --file docs/adr/.next-id`.
**Date:** 2026-12-13

## Context

ADR-0348 added `build-log-mark.mjs` for `RED`, `GREEN`, and `Done` lines. ADR-0364 placed each line above the Summary divider. Steps still type `In progress`, `Tests run`, `Rework`, and `Complete` lines by hand. Hand-typed lines land out of order or hold a wrong wall clock, and `build-log-check.mjs` fails ship. Once the log holds a P3 or P4 block, the divider rule also puts P2 lines under the wrong block.

## Decision

The script writes each marker at the end of the open block. The open block is the last `### P{n}:` block with no `Complete: P{n}` line. If no block is open, the script keeps the divider rule of ADR-0364. The script adds the kinds `In progress`, `Tests run`, and `Rework`. It also adds `Close P{n}`, which reads the clock, fills `End` and `Wall clock`, and adds the `Complete:` line.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Relax `build-log-check.mjs` rules | No script change | Weakens a check | A step must keep every check as strict as today. |
| A second script for close | Smaller scripts | Two places write the log | Entry 0000671 asks for one place. |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The mark script, the build log template, and the implement skill change. |

## Consequences

**Positive:**
- A step types no marker line by hand.
- A close command gives a wall clock that the check accepts.

**Negative:**
- The script gains a second mode, so its usage text grows.

**Risks:**
- A log with an unusual block layout makes the open-block search pick the wrong block.

## Related ADRs

- ADR-0348 - extends
- ADR-0364 - extends
- ADR-0387 - related-to

## Supersedes

- None.

## Superseded By

- None.
