---
title: "Scope - Driver and watcher report every stop and suite"
summary: "Boundaries of step 21."
status: "active"
version: "0.1.0"
---
# Scope - Driver and watcher report every stop and suite

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops

## In Scope

- Status, watcher, driver, and pipeline wait changes for entries 0000824, 0000794, 0000825, 0000826, 0000837, 0000838, and 0000798
- A suite slot limit for entry 0000818
- A shared doc resolver and its suites for entry 0000823

## Out of Scope

- A file on the shared list. The human approves each file.
- A wall-clock measurement of suites that run alone and four at once

## Deferred

- Each file for the shared list. It waits for the human's approval at P3.
