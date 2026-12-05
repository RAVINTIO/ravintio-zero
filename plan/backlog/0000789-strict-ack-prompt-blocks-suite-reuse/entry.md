---
title: "Backlog Entry: 0000789 - The strict ack prompt during a clean clone run blocks suite reuse"
summary: "A step gets the ack prompt while its clean clone run goes on, and the ack write makes P3 run the suite again."
status: "open"
priority: "medium"
theme: "validation"
---
# Backlog Entry: 0000789 - The strict ack prompt during a clean clone run blocks suite reuse

**Source feature:** 0000744-runner-named-suites

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

ADR-0344 keeps the strict hook quiet while `plan/.suite-running` names a live process. A clean clone run writes that marker in the clone, not in the step worktree. A task notification during the P2 run then asked the step to write its session id to `plan/.orchestrator-ack`. That tracked file differed from the tested commit, so `suite-reuse.mjs check` refused the run. P3 then ran the full suite again.

## Suggested Action

Make `clean-clone-test.mjs` mark the source repo while its run goes on. As an alternative, let the reuse check skip the ack file. The second choice changes a check, so it needs its own review.

## Why Deferred

Step 11 changes the test runner. This fix changes a hook path or the reuse check.
