---
title: "Feature Brief - Build log check fixes"
summary: "Three fixes to build-log-check.mjs from backlog entries 0000680, 0000711, and 0000731."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Build log check fixes

**Feature ID:** 0000746-build-log-check-fixes

## Business Goal

The build log check must read only a step's own commits. It must also report a missing marker while the unit is still open. A time that had not yet happened must fail the check.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Check 13 range (0000680) | As a step agent, I merge the base branch, so that its commits never trip check 13 | should-have | 1 |
| Unit check (0000711) | As a step agent, I check one unit at its `Done:` line, so that a missing `RED:` stops P2 at once | should-have | 1 |
| Commit time (0000731) | As a maintainer, I read a finding for a time later than its commit, so that no invented time ships | should-have | 1 |

## Acceptance Criteria

- [ ] A base commit that arrives through a merge gives no check 13 finding.
- [ ] A step's own artefact commit after the `Complete:` time still gives a check 13 finding.
- [ ] `build-log-check.mjs --unit {unit}` fails an inline or docs unit that lacks `RED:` or `GREEN:`.
- [ ] The same command passes a good unit in a log whose later phases do not exist.
- [ ] The implement skill runs the command after each `Done:` line and before the next unit.
- [ ] A line timed 60 seconds after its commit fails. A line at or before its commit passes.
- [ ] The finding names the line, the logged time, and the commit time.

## Scope Boundaries

### In Scope
- `build-log-check.mjs` checks 6, 7, and 13, the implement skill, their tests, and the docs that describe them, in both pack trees

### Out of Scope
- The one-minute margins of checks 3, 10, and 13
- A rewrite of archived build logs

### Deferred
- none
