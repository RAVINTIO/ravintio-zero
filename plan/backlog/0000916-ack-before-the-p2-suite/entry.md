---
title: "Backlog Entry: 0000916 - The strict-mode ack lands before the P2 suite starts"
summary: "A strict-mode ack write after the P2 suite starts makes the finished run stale for reuse."
status: "open"
priority: "low"
theme: "pipeline-speed"
---
# Backlog Entry: 0000916 - The strict-mode ack lands before the P2 suite starts

**Source feature:** 0000894-docs-pass-and-validate-order

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

Source retrospective: `plan/retrospectives/0000894-docs-pass-and-validate-order-2026-12-15.md`.

---

## Problem

The strict-mode banner asked for an ack write 11 minutes after the P2 full suite started. The write changed `plan/.orchestrator-ack`, a tracked file outside `plan/current/`. `suite-reuse.mjs` then refused the finished P2 run, and P3 spent about 36 minutes on a second full run.

## Suggested Action

Write the session id to `plan/.orchestrator-ack` at P0, before the baseline run starts, so that a later banner finds a matching value. The observable condition is that `suite-reuse.mjs check` exits 0 for a P2 run in a session that held no ack at its start.

## Why Deferred

The change edits the orchestrator start actions and the strict-mode hook, which sit outside the scope of this step.
