---
title: "Backlog Entry: 0000801 - No script names the suites that a base merge affects"
summary: "After a manual merge, a step picks the affected suites with a hand-written search."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000801 - No script names the suites that a base merge affects

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Step 4 of initiative 0000733 merged the initiative branch by hand and had to run the affected suites. No script lists them. The step searched the suite files for the names of some merged files and ran 115 suites. A search by hand can miss a suite. The source record is `plan/retrospectives/0000737-driver-live-stops-and-resumes-2026-12-06.md`.

## Suggested Action

Add a script that takes a base and a head and prints each suite that names a changed file. Pass its output to `run-tests.sh`.

## Why Deferred

The script is new work outside the driver change.
