---
title: "Scope - Build log check rejects out-of-order markers"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Build log check rejects out-of-order markers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Version:** 0.153.0

## In Scope

- A batch check in `build-log-check.mjs` for three or more units at one `RED:` and `GREEN:` time.
- A backdate check for a `RED:` time before its unit's `In progress:` time.
- An early-complete check for a `Complete: P{n}` time before the first commit of the phase artefacts.
- One test for each check and one test on an archived clean log.
- The mirror to `ravintio-zero/` and one line in `docs/architecture-overview.md`.

## Out of Scope

- A change to the log format or the ship order.
- A check on `Done:`, `Tests run:`, or other markers.
- A check that the P4 archive exists. Ship runs the check before the archive, so the archive cannot exist yet.
- A fix to archived logs that fail the new checks.

## Deferred

Nothing deferred.
