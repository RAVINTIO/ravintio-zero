---
title: "Feature Brief - Build log check rejects out-of-order markers"
summary: "build-log-check.mjs fails a log whose RED and GREEN markers are batched, whose RED predates its unit start, or whose Complete line comes before the phase work."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Build log check rejects out-of-order markers

**Feature ID:** 0000617-build-log-marker-order

> Built from backlog entry 0000609 by an initiative step (initiative 0000613, step 4).

## Business Goal

The TDD markers in a build log are the evidence that each unit failed before it passed. In initiative 0000544, `build-log-check.mjs` accepted logs whose markers did not show that order. The check must fail those logs so the evidence holds.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Batched marker check | As the ship gate, I fail a log where three or more units share one RED and GREEN timestamp, so that batched markers do not pass as evidence. | must-have | 1 |
| Backdated RED check | As the ship gate, I fail a `RED:` line with a time earlier than its unit's `In progress:` line, so that a RED cannot predate its unit. | must-have | 1 |
| Early Complete check | As the ship gate, I fail a `Complete: P{n}` line that comes before the phase's artefacts, so that a phase cannot close before its work. | must-have | 1 |

## Waves

One wave. All three checks change one script.

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All three checks | The new tests pass and the archived logs of clean steps still pass |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| `ravintio-zero` pack | component-pack | existing | Holds `build-log-check.mjs`, its tests, and the ship text that names the check |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| `plan/current/build-log.md` | `ravintio-zero` pack | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `ravintio-ship` | `build-log-check.mjs` | command line | Exit 0 for clean, 1 for findings, one line per finding |

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node ES modules) |
| Runtime | Node |
| Framework | none |
| Frontend | none |
| Database | none |
| ORM | none |
| Testing | bash suites with `helpers/assert.sh` |
| IaC | none |
| Cloud | none |
| Compute | none |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- Three new checks in `build-log-check.mjs`, each naming the unit or phase and the line number.
- Tests with fixture logs for each check, and a test that archived logs of clean steps pass.
- Mirror every pack edit to `ravintio-zero/`, and update any text that lists the checks.

### Out of Scope
- Changing the log format or the ship order.
- Checks on markers other than `RED:`, `GREEN:`, `In progress:`, and `Complete:`.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| False positives | 0 findings from the new checks on the archived logs of clean steps | A test runs the check on a sample of archived logs |
| Run time | Under 2 seconds for one log | Time of the test run |

## Constraints and Assumptions

### Constraints
- Node only, with no new dependency.
- A `Pin update:` or `Rework:` rule from the chart applies to any suite that pins edited text.

### Assumptions
- Ship runs the check at Step 3, before the archive, so an archive line cannot exist then.

## Scenario Paths

**Happy path:** The agent logs `In progress:`, `RED:`, and `GREEN:` lines at the real times. The check reports clean.

> The ship gate runs the check on a log with ordered markers. It exits 0.

**First-run path:** A log has no `In progress:` line and no RED or GREEN lines.

> The new checks find nothing to compare and add no finding.

**Error / sad path:** A log batches the markers of three units at one time, or closes a phase before its work.

> The check prints one finding for each fault, with the unit or phase and the line number, and exits 1. Ship stops.

**Cross-session continuity:** A session ends mid-run and a new session resumes the same log.

> The check reads the file only. A resumed log with real times in order passes.

## Acceptance Criteria

- [ ] A fixture log where three units carry `RED:` and `GREEN:` lines at one timestamp fails, and the finding names each unit and its line number.
- [ ] A fixture log with a `RED:` time earlier than its unit's `In progress:` time fails, and the finding names the unit and the line number.
- [ ] A fixture log with `Complete: P{n}` before the phase's artefacts fails, and the finding names the phase and the line number.
- [ ] The archived log of a clean step still passes.
