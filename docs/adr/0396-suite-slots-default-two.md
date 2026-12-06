---
title: "ADR 396: Suite slots default to two"
summary: "A clean-clone suite run takes one of 2 slots, and the chart can set another count."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0396 - Suite slots default to two

**Feature:** 0000840-driver-watcher-report-stops
**Component:** ravintio-zero
**File:** `docs/adr/0396-suite-slots-default-two.md`
**Date:** 2026-12-06

## Context

At Concurrency 4, four steps ran the full suite at once and one run took over 45 minutes. Each step then waited longer to write ready.

## Decision

The chart accepts a Suite concurrency field with a default of 2. clean-clone-test.mjs takes a slot as a lock file before it runs and frees it on every exit. A step that waits prints the wait and its length. The default of 2 is the entry's stated value. The step took no wall-clock measurement.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Limit through the step count | No new field | A cap on steps also caps the work that needs no suite | Steps and suites differ |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The driver lane gains a suite limit with no change to the driver. |

## Consequences

**Positive:**
- Suites no longer compete four at a time.

**Negative:**
- A step may wait while a slot sits idle if a holder dies and its lock stays.

**Risks:**
- A dead holder's slot counts as free, and a test covers it.

## Related ADRs

None.
