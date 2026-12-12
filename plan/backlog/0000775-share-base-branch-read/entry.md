---
title: "Backlog Entry: 0000775 - Two scripts copy the read of the initiative branch"
summary: "reserve-id.mjs and backlog-uncommitted.mjs each hold the branch pattern, the counter pattern, and the git guards."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000775 - Two scripts copy the read of the initiative branch

**Source feature:** 0000739-status-warns-uncommitted-entries

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-zero/scripts/reserve-id.mjs` and `ravintio-zero/scripts/backlog-uncommitted.mjs` repeat these parts:

- the initiative branch pattern
- the counter value pattern
- the read of the `**Branch:**` line
- the git guard flags and the list of git repo variables to drop

A change to one copy alone lets the status warning and the reservation disagree.

## Suggested Action

Move the shared parts into a module that runs nothing on import, and import it from both scripts. Each caller keeps its own timeout and extra guards.

## Why Deferred

The improvement review of step 6 found it. The change edits `reserve-id.mjs`, which the design of step 6 does not list.
