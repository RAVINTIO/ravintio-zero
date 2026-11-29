---
title: "ADR 0361: Monitor expiry and re-arm"
summary: "The baseline and suite wait rules name the 10-minute Monitor expiry, the re-arm, and a background command wait."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000633-monitor-expiry-rearm"
---
# ADR-0361 - Monitor expiry and re-arm

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Component:** ravintio-zero
**File:** `docs/adr/0361-monitor-expiry-and-rearm.md`
**Date:** 2026-11-29T19:29:00Z

## Context

A step session waits for its suite with a Monitor on the end marker. A Monitor expires after 10 minutes with no event, also in persistent mode. A 30-minute suite in step 0000557 needed three re-arms, and each cost a turn. The rules named the end marker and the process id, and they named no expiry.

## Decision

Add one sub-bullet under rule `p0-start-baseline` and one under rule `orc-p3-fast-suite-wait`. Each names the preferred wait and the fallback.

- The preferred wait runs the suite as the background command itself, with a 7200000 timeout. The harness wakes the step when the command exits, so no Monitor can expire.
- A step that uses a Monitor re-arms it on the same end marker after each 10-minute expiry, until the suite ends.
- The suite runs as the background command itself. A subshell that the shell sends to the background makes the command exit at once.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Name only the re-arm | Smaller text | Each long suite still costs turns | The background wait avoids the cost |
| Name only the background wait | Smaller text | A step that already holds a Monitor has no guidance | The fallback covers that step |

## Consequences

- Positive: a long suite costs no extra turns on the preferred wait.
- Positive: a step that uses a Monitor knows to re-arm it.
- Negative: two rules each grow by one sub-bullet, and the two texts must stay in step.
