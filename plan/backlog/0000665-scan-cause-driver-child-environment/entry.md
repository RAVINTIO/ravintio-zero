---
title: "Backlog Entry: 0000665 - plan scan cause for the driver child environment"
summary: "The plan scan has no cause for a new variable in the driver's child environment, so a suite that diffs that environment fails first in CI."
status: "open"
priority: "medium"
theme: "tests"
---
# Backlog Entry: 0000665 - plan scan cause for the driver child environment

**Source feature:** 0000614-step-temp-variable

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 1 added `RAVINTIO_STEP_TMP` to the environment that the driver gives each step session. `test-0000151-req-013-roadmap-telemetry-labels.sh` diffs the whole child environment and failed on CI shard 4 of PR 271. The plan skill's test impact scan (`references/test-impact-causes.md`) has no cause for a change to that environment. The postmortem of 2026-11-26 (`plan/postmortems/2026-11-26-driver-flags-pinned-by-suites.md`) names the same gap. The postmortem of 2026-11-29 (`plan/postmortems/2026-11-29-driver-environment-pinned-again.md`) repeats it.

## Suggested Action

Add a cause to `test-impact-causes.md`: a run that adds or removes a variable in the driver's child environment lists the suites that diff that environment. Add a test that pins the cause text.

## Why Deferred

The step's chart row covers the temp variable only. The scan text belongs to the pipeline text fixes of the same initiative.
