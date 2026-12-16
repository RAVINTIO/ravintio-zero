---
title: "Backlog Entry: 0000933 - Windows shards still finish more than 60 seconds apart"
summary: "Weighted shards meet the 420-second target for each Windows shard, but runner speed spreads them by up to 170 seconds."
status: "open"
priority: "low"
theme: "ci"
---
# Backlog Entry: 0000933 - Windows shards still finish more than 60 seconds apart

**Source feature:** 0000902-powershell-suites-and-ci-duration

**Source phase:** P4 Ship

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

Three attempts of CI run 49726977436 on PR 364 took 436, 402, and 371 seconds. The Windows shards spread by 170, 127, and 65 seconds. Shard 4 took 405 seconds in one attempt and 265 in the next, with the same suites. A fixed split cannot remove that variance.

## Suggested Action

After several more runs, update `tests/shard-weights-windows.tsv` if one shard stays the slowest. Otherwise drop the 60-second goal.

## Why Deferred

It needs more runs than one step can take.
