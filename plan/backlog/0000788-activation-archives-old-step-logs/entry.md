---
title: "Backlog Entry: 0000788 - Activation archives old step logs"
summary: "Step logs from the last initiative stay in plan/.initiative-logs/, so the status script reports a stop that belongs to an older initiative."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000788 - Activation archives old step logs

**Source feature:** claude-code-launcher initiative 0000089

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

After claude-code-launcher activated initiative 0000089, `initiative-status.mjs` printed `stop step 3: I-D Advance: Blocked: queue stopped on step 3. merge-queue: title mismatch.` The line came from `plan/.initiative-logs/step-3.log`, which initiative 0000076 wrote on 2026-11-30. Step 3 of 0000089 had not started. A step log counts as a live stop when it holds a `queue stopped on step {n}` line, and nothing clears the logs between initiatives.

## Suggested Action

`initiative-activate.mjs` moves each file in `plan/.initiative-logs/` to a folder named after the old initiative before the driver starts. A test activates a second initiative over old logs and checks that the status script reports no stop.

## Why Deferred

The change edits a pack script, which a claude-code-launcher step must not edit.
