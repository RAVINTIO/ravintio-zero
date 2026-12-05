---
title: "Backlog Entry: 0000777 - The plan asks for a real sample of a host-written input"
summary: "A parser passed its tests and refused every real file, because no requirement held a captured sample."
status: "open"
priority: "medium"
theme: "planning"
---
# Backlog Entry: 0000777 - The plan asks for a real sample of a host-written input

**Source feature:** 0000747-ship-order-and-suite-reuse

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`suite-reuse.mjs` reads a file that the host harness saves. Its tests built that file by hand, so they missed the trailer line that the harness adds. The source record is `plan/postmortems/2026-12-05-reuse-check-passed-tests-and-missed-real-output.md`.

## Suggested Action

Ask the plan skill for this when a unit parses a file or stream that another program writes. The requirement holds a sample captured from a real run, and one test reads it.

## Why Deferred

The change edits the plan skill, which is outside the scope of step 14.
