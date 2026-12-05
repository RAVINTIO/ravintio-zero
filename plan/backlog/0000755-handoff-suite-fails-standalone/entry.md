---
title: "Backlog Entry: 0000755 - The handoff suite fails when a step runs it alone"
summary: "test-0000493-req-001-003-handoff.sh passes under the runner and fails three checks when a step session runs it directly."
status: "open"
priority: "low"
theme: "testing"
---
# Backlog Entry: 0000755 - The handoff suite fails when a step runs it alone

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-zero/tests/test-0000493-req-001-003-handoff.sh` fails the three checks of "REQ-002 AC-3: a dead supervisor restarts the session" when a step session runs it with `bash`. It failed the same way on base commit 019a7576, with the four `RAVINTIO_INITIATIVE_*` variables unset. Two full runs through `run-tests.sh` on the same machine passed it. The cause is unknown. The runner's environment is the likely difference.

## Suggested Action

Find the variable or setting that the runner provides and the suite needs. Set it in the suite.

## Why Deferred

The suite fails without the change of this run, and it is outside its scope.
