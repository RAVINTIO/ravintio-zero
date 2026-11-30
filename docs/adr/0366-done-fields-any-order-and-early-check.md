---
title: "ADR 0366: Done fields in any order and an early unit check"
summary: "Rule 7 finds inline or docs in any Done field, and build-log-mark.mjs refuses an unproven unit."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000653-rule-7-done-field-order"
---
# ADR-0366 - Done fields in any order and an early unit check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Component:** ravintio-zero
**File:** `docs/adr/0366-done-fields-any-order-and-early-check.md`.
**Date:** 2026-11-29

## Context

Rule 7 reads the second `Done:` field as the tier and the first as the class. A consumer log wrote `(inline, primary, none, ...)`. Rule 7 skipped every unit and the check passed with no RED or GREEN line. A second consumer log found a unit with no markers only at P3.

## Decision

Rule 7 treats a `Done:` line as inline when any of its first three fields equals `inline`. It treats the line as docs when any of them equals `docs`. It adds a finding when `inline` is not in the tier field or `docs` is not in the class field. `build-log-mark.mjs Done` refuses a class outside the five known classes. It also refuses an inline or docs unit that has no earlier `RED:` and `GREEN:` line in the log.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Fail only an out-of-order line | Small change | A swapped line still skips the RED check if the finding is ignored | The check must still require the markers |
| Run the whole check at each Done | One code path | Slow, and it reports findings for other units | The unit check needs only its own markers |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `build-log-check.mjs`, `build-log-mark.mjs`, and `agent-dispatch-standards.md` change. |

## Consequences

**Positive:**
- A swapped `Done:` line no longer skips the RED and GREEN check.
- A unit with no markers stops at the Done command, before the next unit starts.

**Negative:**
- A flow that logs an inline unit with no markers now fails at the Done command.

**Risks:**
- Older logs with a swapped line fail the check. Ship reads only the current log.

## Related ADRs

- ADR-0348 - extends
- ADR-0353 - extends

## Supersedes

- None.

## Superseded By

- None.
