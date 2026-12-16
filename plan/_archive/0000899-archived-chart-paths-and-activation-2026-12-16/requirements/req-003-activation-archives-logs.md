---
title: "Requirement: REQ-003 - Activation moves old step logs"
summary: "Activation moves old step logs."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Activation moves old step logs

**Feature:** 0000899-archived-chart-paths-and-activation
**Source:** US-003
**Priority:** must-have

## User Story

As a coordinator, I activate an initiative, so that no old stop shows.

## Functional Requirements
- Activation moves each file in `plan/.initiative-logs/` to a subfolder named after the newest archived initiative.
- It moves nothing while the driver lock exists, and it refuses a symlinked log folder.

## Acceptance Criteria
- [ ] AC-1: old logs
  - Given a `step-3.log` with a queue stop from an older initiative
  - When activation runs and then the status script
  - Then the status script reports no stop
- [ ] AC-2: driver running
  - Given a driver lock file
  - When activation runs
  - Then the logs stay in place
- [ ] AC-3: symlinked folder
  - Given `plan/.initiative-logs` is a symlink
  - When activation runs
  - Then it prints a `Blocked:` line and moves nothing

## Dependencies
- None
