---
title: "Backlog Entry: 0000907 - P3 runs the runner pre-flight"
summary: "P3 runs only touched and pinned suites, so a new test helper that the runner does not list fails in CI."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000907 - P3 runs the runner pre-flight

**Source feature:** 0000880-closing-push-waits-for-the-pipeline-run

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

Step 4 of initiative 0000876 added `helpers/pipeline-wait-stub.sh` under `ravintio-zero/tests/`. The runner lists every known helper in `run-tests.sh`, so the pre-flight named the new file as stray. Three suites failed in CI, and P3 had run none of them. P3 runs the suites that the plan names and the suites that pin edited files. It never runs `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh`, which takes seconds. The source retrospective is `plan/retrospectives/0000880-closing-push-waits-for-the-pipeline-run-2026-12-13.md`.

## Suggested Action

Add the pre-flight command to the P3 test step of `ravintio-validate-and-accept`. Also add it to the `Test impact` causes in `ravintio-plan` for a unit that adds a file under `ravintio-zero/tests/`.

## Why Deferred

It changes two skills and their suites, which is outside the scope of the step.
