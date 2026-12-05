---
title: "Backlog Entry: 0000755 - A plan names when long-running script state resets"
summary: "A plan that adds state to a long-running script names no reset point, so a review finds the gap after the code lands."
status: "open"
priority: "low"
theme: "plan"
---
# Backlog Entry: 0000755 - A plan names when long-running script state resets

**Source feature:** 0000735-watcher-relays-every-event

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The plan of feature 0000735 gave the serial watcher path one record of seen lines. It did not say that the record outlives a step. A later step's repeated line then printed nothing. No requirement or plan check asked for the reset point.

## Suggested Action

Add a rule to the plan skill. A requirement that adds state to a long-running script names what resets it. It also gets one criterion across that reset.

## Why Deferred

The rule changes the plan skill, which is outside this watcher fix.
