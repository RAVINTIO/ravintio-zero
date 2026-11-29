---
title: "Backlog Entry: 0000671 - Rebalance the Windows test shards"
summary: "Windows shard 2 runs 7 minutes while the other shards run 3 to 4.5 minutes, so CI breaches the 420 second target."
status: "open"
priority: "low"
theme: "ci"
---
# Backlog Entry: 0000671 - Rebalance the Windows test shards

**Source feature:** 0000633-monitor-expiry-rearm

**Source phase:** P4 Ship

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

The CI run for PR 280 took 430 seconds, above the 420 second target in `ravintio-zero/standards/testing-standards.md`. The longest job was `windows-powershell shard 2` at 7m0s. Shards 1, 3, and 4 ran 3m16s to 4m31s. The build report of 0000633 shows the breach. The source is the retrospective `plan/retrospectives/0000633-monitor-expiry-rearm-2026-11-29.md`.

## Suggested Action

Move suites out of shard 2 until the four Windows shards finish within a minute of each other. Check the next run against the 420 second target.

## Why Deferred

It changes the CI shard split, which is outside the scope of a skill text change.
