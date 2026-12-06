---
title: "Backlog Entry: 0000797 - Driver suite fixtures miss real log shapes and restart paths"
summary: "Two reworks in step 4 came from cases that the first suites lacked: a restart with a live record, and a build log that ends with the summary table."
status: "open"
priority: "medium"
theme: "testing"
---
# Backlog Entry: 0000797 - Driver suite fixtures miss real log shapes and restart paths

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Review in P2 found two faults after green suites. A restart queued a ready step with a live record, and an old archive folder never cleared one. The summary table of a real build log also hid a final `Resolved:` line.

## Suggested Action

The test impact causes ask for a fixture made from the real template when code reads a pipeline record. They also ask for one case for each path that reaches a changed decision, including a restart.

## Why Deferred

The change edits the plan skill, which is outside the scope of step 4.
