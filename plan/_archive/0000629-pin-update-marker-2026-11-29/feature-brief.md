---
title: "Feature Brief - Pin update marker needs no postmortem"
summary: "Add a Pin update marker that build-log-check.mjs accepts without a postmortem when the plan names the pinned suite."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Pin update marker needs no postmortem

**Feature ID:** 0000629-pin-update-marker

## Business Goal

The chart tells a step to update a pinned test and log a `Rework:` line. `build-log-check.mjs` then fails ship until a postmortem exists. The plan already lists the pin under `## Test impact`, so no failure got through. This step gives the planned update its own marker.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Pin update marker | As a step agent, I log a `Pin update:` line for a planned pin change, so that ship needs no postmortem for it. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000586, pulled in from the step 16 row.

## Scope Boundaries

### In Scope
- A `Pin update:` check in `build-log-check.mjs`.
- Marker text in the governance standard, the exception-stops reference and the `build-log` template.
- One regression test in each test tree.

### Out of Scope
- The chart row text, which already names the marker.
- Any change to `Rework:` handling or to `workflow-metrics.mjs`.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: a step plans a pin update, names the suite under `## Test impact`, logs `Pin update:`, and ship passes with no postmortem.
- First-run path: a consumer repo with no prior run uses the same marker and the same plan check.
- Error path: a step logs `Pin update:` for a suite the plan does not name. The check fails and names the suite.
- Cross-session continuity: the marker lives in the build log, so a resumed session reads it against the same plan.

## Acceptance Criteria

- [ ] A `Pin update:` line passes check 8 with no postmortem when `execution-plan.md` names the suite.
- [ ] A `Pin update:` line for an unnamed suite fails, and every `Rework:` line still needs a postmortem.
- [ ] The governance standard, the exception-stops reference and the template document the marker.
