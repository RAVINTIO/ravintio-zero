---
title: "ADR 395: A free resume needs a recorded stop"
summary: "An uncounted resume needs a stop record at session start, and a record binds to its own build log."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0395 - A free resume needs a recorded stop

**Feature:** 0000840-driver-watcher-report-stops
**Component:** ravintio-zero
**File:** `docs/adr/0395-free-resume-needs-a-stop-record.md`
**Date:** 2026-12-06

## Context

Security finding S-002 shows that any new final Resolved: line earns an uncounted resume. A step can then run 8 sessions in one driver run. Finding S-004 shows that the archived log of an older attempt can clear a held stop.

## Decision

A session earns an uncounted resume only if a stop record held a stop at its start. A record stores the creation time of its build log, and a log of an older attempt never clears it. The driver does not adopt the wider cap.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Record the wider cap as a decision | No code change | A step runs up to 8 sessions | The cap stays 3 sessions |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The driver counts a session unless a record held a stop at its start. |

## Consequences

**Positive:**
- The resume cap holds at 3 sessions.

**Negative:**
- A step that resolves a stop outside the driver's view uses a counted resume.

**Risks:**
- A record from an older driver has no log time, so it binds to nothing until the next save.

## Related ADRs

[ADR 0389](0389-driver-records-live-stops.md) set the stop record.
