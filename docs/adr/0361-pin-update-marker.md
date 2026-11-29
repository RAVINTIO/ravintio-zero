---
title: "ADR 0361: Pin update marker"
summary: "A Pin update line passes build-log-check.mjs without a postmortem when the plan names the pinned suite."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000629-pin-update-marker"
---
# ADR-0361 - Pin update marker

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000629-pin-update-marker
**Component:** ravintio-zero
**File:** `docs/adr/0361-pin-update-marker.md`
**Date:** 2026-11-29T19:28:09Z

## Context

A step that edits pinned text must also update the pin. The chart told the step to log a `Rework:` line for it. Check 8 of `build-log-check.mjs` counts each `Rework:` line as a stop and fails ship until a postmortem exists. The plan already lists the pinned suite under `## Test impact`, so the change follows the plan and no failure got through.

## Decision

Add a marker `Pin update: {suite file}: {reason} ({ISO-8601 timestamp})`. Check 8 passes the line with no postmortem when `execution-plan.md` names the suite file. If the plan does not name it, the check reports a finding that names the suite. Every `Rework:` line still needs a postmortem. The human approved this widening of the check on 2026-11-28 in the chart.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Pass every `Rework:` line that mentions a pin | No new marker | A real failure could hide behind the word | The check could not tell a planned edit from a failure |
| Require a short postmortem for each pin update | No check change | Writes a record for a planned change | The record holds no cause to learn from |

## Consequences

- Positive: a planned pin update costs no postmortem.
- Positive: the plan is the proof, so the check stays tied to evidence.
- Negative: a step must name the suite in the plan before it logs the marker.
