---
title: "Backlog Entry: 0000920 - A queue item filing leaves the backlog index stale"
summary: "The queue item that files a backlog entry never says to run backlog-index.mjs, so the index misses the entry and a suite fails."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000920 - A queue item filing leaves the backlog index stale

**Source feature:** 0000884-adr-renumber-covers-every-reference

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

The item `backlog-coordinator-id-clashes-with-step-branch-ids` told the step to write one entry to `plan/backlog/{id}-.../entry.md` and commit it. It did not say to regenerate `plan/backlog/index.md`. The first commit of step 8 held entry 0000919 with no index row. On the base commit, `test-0000321-req-005-applied.sh` failed because the committed index differed from a fresh run.

Source: retrospective `plan/retrospectives/0000884-adr-renumber-covers-every-reference-2026-12-15.md`.

## Suggested Action

Have the I-C Run queue rule tell the step to run `node ravintio-zero/scripts/backlog-index.mjs` and commit the index with a filed entry. A step that files a backlog entry then never leaves a stale index.

## Why Deferred

The change edits the I-C Run rule in `roadmap-standards.md`, which is outside the three entries of step 8.
