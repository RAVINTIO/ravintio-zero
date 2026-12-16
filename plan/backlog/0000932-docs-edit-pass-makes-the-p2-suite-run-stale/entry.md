---
title: "Backlog Entry: 0000932 - The docs edit pass makes the P2 suite run stale"
summary: "P3 runs its docs edit pass after the P2 full run, so each doc fix costs a second full run."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000932 - The docs edit pass makes the P2 suite run stale

**Source feature:** 0000902-powershell-suites-and-ci-duration

**Source phase:** P4 Ship

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

The implement skill runs the full suite at the end of P2. The validate skill then runs a docs edit pass, and any edit makes that run stale. Step 26 ran a second full run of about 35 minutes. See `plan/retrospectives/0000902-powershell-suites-and-ci-duration-2026-12-16.md`.

## Suggested Action

Move the docs edit pass before the P2 full run. Observable condition: a run with doc fixes reuses the P2 run in P3.

## Why Deferred

It changes the phase order in two skills, outside step 26.
