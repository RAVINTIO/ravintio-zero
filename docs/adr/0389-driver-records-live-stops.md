---
title: "ADR 0389: The driver records live stops"
summary: "The driver reads each step build log while the session runs and keeps a stop live until a Resolved line follows. A session that ends on a Resolved line does not use up a resume."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0389 - The driver records live stops

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000737-driver-live-stops-and-resumes
**Component:** ravintio-zero
**File:** `docs/adr/0389-driver-records-live-stops.md`
**Date:** 2026-12-05

## Context

The driver read a step build log only after the session ended. On 2026-11-29 a step rewrote its own `Blocked:` line while it ran. The driver saw no stop. A session that ended on a `Resolved:` line also used up one of the 2 resumes.

## Decision

The driver reads the step build log on each stream event and once a second. It records an open stop line with the count of `Resolved:` lines. The stop stays live until the log holds more `Resolved:` lines. The record is `plan/.initiative-logs/step-{n}.stop.json`, owned by the driver, and it names the feature id. The driver stops the step when the session ends, not before. It also reads the record before it queues a ready step, so a restart or a handoff never merges a stopped step.

If the last line that a session adds to the build log is a `Resolved:` line, the next resume does not count. A step gets at most 5 uncounted resumes in one driver run.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Stop the session when the line appears | Stops work sooner | Also stops a step that resolves its own stop from a queue item | It breaks a valid flow |
| Read the stop lines from git history | Needs no polling | A step can rewrite a line before it commits | It misses the fault |
| Keep the record only in memory | No new file | A new driver loses the stop | A restart is the usual next action |
| Skip the count for every session with a new `Resolved:` line | Fewer conditions | A session that resolved early and then ended early also skips | The entry names the last line |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | The driver gains a module and one file for each stopped step |

## Consequences

**Positive:**
- A rewritten stop line still stops the step.
- A resolved block leaves both resumes for a later miss.

**Negative:**
- A stop line written by mistake needs a `Resolved:` line.

**Risks:**
- A line that lives for under a second on a loaded machine can pass.

## Related ADRs

- ADR-0362 - related-to: the same driver loop
- ADR-0368 - related-to: the approval commit adds the `Resolved:` line that clears a record
