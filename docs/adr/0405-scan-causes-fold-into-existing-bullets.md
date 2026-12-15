---
title: "ADR 0405: Scan causes fold into existing bullets"
summary: "Five new plan scan causes join existing bullets as sub-labels, so the scan keeps its 25 line cap."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000887-plan-scan-causes-for-anchors-and-living-docs"
---
# ADR-0405 - Scan causes fold into existing bullets

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Component:** ravintio-zero
**File:** `docs/adr/0405-scan-causes-fold-into-existing-bullets.md`
**Date:** 2026-12-15T03:22:50Z

## Context

Six backlog entries ask for new plan scan causes. The scan holds 25 non-blank lines, and the suites `test-0000383`, `test-0000567`, and `test-0000741` cap it at 25. Entry 0000784 says its new cause needs a higher cap. ADR-0358 took that route and raised the cap from 21 to 22 in seven suites. Initiative 0000876 says to take the option that widens no check.

## Decision

Keep the cap at 25. Fold each new cause into an existing anchored bullet.

- Anchor placement and the enclosing rule grep extend `piv-cause-anchor-edit`.
- The `orch_section` grep extends `piv-cause-reference-edit`.
- The step log guard extends `piv-cause-new-test-file`.
- The sub-label `Git in a caller's repo` joins `piv-cause-diff-reader`.
- The sub-label `Living doc edit` joins `piv-cause-fixture-pinned`.

`piv-cause-new-test-file` already uses bold sub-labels, so the form has a precedent.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Raise the cap to 27 in every cap suite | Each cause gets its own bullet and anchor | Edits many suites and widens a check | The chart says to widen nothing |
| Free lines by merging two existing bullets | Keeps one bullet for each cause | Breaks `assert_rule` pins on the merged ids | Costs more than it saves |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `test-impact-causes.md` gains text in five bullets and no line |

## Consequences

**Positive:**
- The scan cap and the cap suites stay as they are.
- Each suite that pins a bullet keeps passing.

**Negative:**
- A bullet grows longer, so a reader finds a cause by its sub-label.
- Each later cause needs another fold or a cap change.

**Risks:**
- A bullet grows long enough to fail a wording test. The suites catch it in P2.

## Related ADRs

- ADR-0358 - related-to: it raised the cap by one line for the anchor edit cause.

## Supersedes

- none

## Superseded By

- none
