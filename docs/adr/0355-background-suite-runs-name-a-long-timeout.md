---
title: "ADR 0355: Background suite runs name a long timeout"
summary: "The P0 baseline step and the P3 clean-clone rule name a background timeout of 7200000."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000626-background-suite-timeout"
---
# ADR-0355 - Background suite runs name a long timeout

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Component:** ravintio-zero
**File:** `docs/adr/0355-background-suite-runs-name-a-long-timeout.md`
**Date:** 2026-11-29T09:05:00Z

## Context

A background command stops after 10 minutes unless the caller passes a longer `timeout`. The pack suite needs about 25 minutes. In a consumer repo, the P0 baseline run and the first P3 clean-clone run of one step both stopped at the limit. Each stop cost a rerun and about 10 minutes.

## Decision

Name a background `timeout` of 7200000 in the two instructions that start a suite run.

- Step 4 of Discovery Start Actions gets a sub-bullet for the baseline run. The entry named step 15, but the baseline run is step 4.
- The `p3-clean-clone` rule gets one sentence for the clean-clone run.
- The change adds text and leaves every existing line as it was.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|--------------|
| Set the `timeout` inside `clean-clone-test.mjs` | One place | The host limit applies to the caller, not the script | The script cannot raise the host limit |
| Name a shorter `timeout`, such as 3600000 | Stops a hung run sooner | A slow machine can pass 60 minutes | The chart names 7200000 for slow runs |

## Consequences

- Positive: a 25-minute suite run ends with its own result.
- Positive: no rerun costs 10 minutes.
- Negative: a hung run holds a session for up to two hours.
- Negative: two instructions now hold the same number, so a later change must edit both.
