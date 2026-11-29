---
title: "Backlog Entry: 0000666 - P2 runs the test pre-flight after a new test file"
summary: "A new file under tests/ that is not a suite needs an entry in run-tests.sh, and nothing in P2 checks it before CI."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000666 - P2 runs the test pre-flight after a new test file

**Source feature:** 0000621-working-step-sandbox

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 8 of initiative 0000613 added `ravintio-zero/tests/helpers/sandbox-serial.sh`. The helper was not in `KNOWN_NON_SUITES` of `run-tests.sh`. CI job `bash-suites shard 3` failed with `Undiscovered file`. The plan listed `run-tests.sh` under the New test file cause but gave the edit to no unit. The step skipped the local full run, so the pre-flight check never ran before CI.

## Suggested Action

- Add one line to the `ravintio-implement` skill. After a new file under a `tests/` folder, run `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh`.
- Optionally make the plan skill turn each Test impact row into a unit or a checklist line.

Source retrospective: `plan/retrospectives/0000621-working-step-sandbox-2026-11-29.md`.

## Why Deferred

It changes a skill text, which is outside the scope of step 8.
