---
title: "Backlog Entry: 0000700 - plan checks test file names against the runner"
summary: "The 0000640 plan named a script that run-tests.sh flagged as an undiscovered suite."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000700 - plan checks test file names against the runner

**Source feature:** 0000640-codex-end-to-end-test
**Source phase:** P4
**Deferral source:** retrospective plan/retrospectives/0000640-codex-end-to-end-test-2026-11-30.md
**Date filed:** 2026-11-30

---

## Problem

The 0000640 plan named a script `test-codex-setup.sh` under `ravintio-zero/tests/e2e/`. `run-tests.sh` flags a suite-shaped file in a subfolder as undiscovered, so the first run failed. The agent renamed the script. No plan check reads the runner's discovery rule.

## Suggested Action

When a plan adds a test file, the plan scan compares the name and folder with the discovery rule in `ravintio-zero/tests/run-tests.sh` and lists each mismatch.

## Why Deferred

The fix changes the plan skill, which is outside a test-only step.

## Source retrospective

`plan/retrospectives/0000640-codex-end-to-end-test-2026-11-30.md`
