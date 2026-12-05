---
title: "ADR 0387: Build log check unit mode and time skew"
summary: "build-log-check.mjs gains a unit mode for check 7. Check 6 allows 5 seconds of clock skew, and check 13 skips merged commits."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000746-build-log-check-fixes"
---
# ADR-0387 - Build log check unit mode and time skew

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000746-build-log-check-fixes
**Component:** ravintio-zero
**File:** `docs/adr/0387-build-log-check-unit-mode-and-time-skew.md`
**Date:** 2026-12-05T08:33:00Z

## Context

Check 7 finds a unit with no `RED:` line, but the full check runs only at ship. The full check also fails any log whose later phases do not exist yet. Check 6 allows 60 seconds. As a result, a step passed with a logged time 26 seconds ahead of its commit. Check 13 counts commits that a base merge brings.

## Decision

- Add `build-log-check.mjs --unit {unit}`. It runs check 7 only and reports one unit. The implement skill runs it after each `Done:` line.
- Check 6 allows 5 seconds of clock skew, as the initiative chart approved. Its finding names both times.
- Check 13 reads its range with `--first-parent --no-merges`, as check 10 does.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| A second script for the unit check | The full check stays unchanged | Two copies of check 7 can drift | One rule needs one source |
| Rely on the refusal in `build-log-mark.mjs` | No new mode | A hand-written `Done:` line skips it | The gap stays open |
| Keep the 60-second margin | No false findings | An invented time passes | The entry asks for a small skew |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `build-log-check.mjs` and the implement skill change |

## Consequences

**Positive:**
- A missing marker stops P2 before the next unit.
- A merged base commit no longer moves check 13.

**Negative:**
- Each unit costs one more command.
- Check 13 skips a phase whose artefacts all arrive through a merge.

**Risks:**
- A typed time more than 5 seconds ahead of its commit now fails ship.

## Related ADRs

- ADR-0355 - extends
- ADR-0366 - extends
