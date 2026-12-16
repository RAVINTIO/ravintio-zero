---
title: "Backlog Entry: 0000933 - Windows shards still finish more than 60 seconds apart"
summary: "A slow Windows runner can push one weighted shard past 420 seconds, and shards spread by up to 240 seconds."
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

Three attempts of CI run 49726977436 on PR 364 took 436, 402, and 371 seconds. The Windows shards spread by 170, 127, and 65 seconds, each within 420 seconds. Run 49730126730 took 475 seconds. Windows shard 1 took 463 seconds there, against 223 to 342 for the others. Its suites each ran about twice as slowly as in an earlier attempt. A fixed split cannot remove that variance.

## Suggested Action

Add Windows shards, up to 6, so a slow runner still finishes within 420 seconds. Then drop the 60-second goal. Observable condition: several runs keep every Windows shard within 420 seconds.

## Why Deferred

It adds runner minutes, and the step had archived its run.
