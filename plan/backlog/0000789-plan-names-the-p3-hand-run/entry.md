---
title: "Backlog Entry: 0000789 - The plan does not say how P3 runs the software"
summary: "P3 needed a scratch script for a hand run of the driver, and no earlier phase had planned where that run lives."
status: "open"
priority: "medium"
theme: "initiative-tooling"
---
# Backlog Entry: 0000789 - The plan does not say how P3 runs the software

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

P3 of step 4 needed a hand run of the driver. `gate-write` refused the scratch script, because the step temp folder sits outside the Component Paths. The run stopped and waited from 05:36 to 08:29 on 2026-12-05.

## Suggested Action

The plan skill names the P3 execution method for each acceptance criterion. If a criterion needs a driving script, the plan makes it a suite case under the Component Paths. `gate-write` stays as strict as it is.

## Why Deferred

The change edits the plan skill, which is outside the scope of step 4.
