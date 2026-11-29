---
title: "Backlog Entry: 0000672 - CI duration threshold breach"
summary: "The workflow governance table flags a green CI run as a breach because the 420-second threshold sits below the usual run time."
status: "open"
priority: "low"
theme: "ci"
---
# Backlog Entry: 0000672 - CI duration threshold breach

**Source feature:** 0000619-activate-accepts-early-branch

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

The `workflow-metrics.mjs` table in step 6 of initiative 0000613 reports `Longest CI run (seconds)` as 440 against a threshold of 420, and marks a breach. The run was green. The longest job was `windows-powershell shard 2` at 6 minutes 12 seconds. The metric reads the run time from first start to last update, so shard time and queue wait count together.

## Suggested Action

Profile three recent green runs. Then raise the threshold to a value that a green run clears, or add shards until the run clears 420 seconds. Observable condition: a green run of the same size shows `ok` in the table.

## Why Deferred

It needs a profile of several runs and a choice between a new threshold and more shards. It changes no step 6 file.
