---
title: "Backlog Entry: 0000936 - Plan runs the real script that a stub replaces"
summary: "A suite stubbed pack setup, so a side effect of the real setup stayed unseen until a run by hand."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000936 - Plan runs the real script that a stub replaces

**Source feature:** 0000903-eval-clone-isolation

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

In step 27, the eval suites used a stub `setup.sh`. The real setup makes an empty `plan/current/` folder, and the runner then scored every brief 0. No planned check ran the real script. The record is `plan/postmortems/2026-12-16-stub-and-signal-gaps-in-the-eval-runner.md`.

The retrospective is `plan/retrospectives/0000903-eval-clone-isolation-2026-12-16.md`.

## Suggested Action

Add a rule to the plan rules reference: when a suite stubs a pack script, plan one case that runs the real script.

## Why Deferred

The change edits a plan skill reference, which is outside the scope of this step.
