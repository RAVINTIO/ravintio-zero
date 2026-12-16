---
title: "Backlog Entry: 0000927 - The watcher restore check fails on a slow runner"
summary: "The AC-6 restore case of the watcher events suite failed once in CI and passed on a rerun."
status: "open"
priority: "medium"
theme: "tests"
---
# Backlog Entry: 0000927 - The watcher restore check fails on a slow runner

**Source feature:** 0000899-archived-chart-paths-and-activation

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

`test-0000735-req-001-watcher-events.sh` failed three assertions under `REQ-002 AC-6` in run 49683503205, shard 2. The restore marker did not print in time, and the count of lines with no time was 20. The same commit passed on a rerun. Two local full runs also passed.

## Suggested Action

Find what the restore case waits on, and make it wait for the watch script state instead of a time limit. The failed job log holds the output.

## Why Deferred

Step 23 does not change the watch script or this suite.
