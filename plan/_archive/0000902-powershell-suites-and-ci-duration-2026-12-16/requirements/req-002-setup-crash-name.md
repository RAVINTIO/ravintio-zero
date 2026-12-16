---
title: "Requirement: REQ-002 - named setup crash"
summary: "A setup.ps1 crash in a test names its exit code and PowerShell version."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - named setup crash

**Feature:** 0000902-powershell-suites-and-ci-duration
**Source:** US-002
**Priority:** should-have

## User Story

As a maintainer, I see a setup crash named, so that I can report it.

## Functional Requirements

- `Invoke-Setup` treats an exit code of 128 or more, or below 0, as a crash.

## Acceptance Criteria

- [ ] AC-1: crash named
  - Given a `setup.ps1` that exits 139
  - When `Invoke-Setup` runs it
  - Then `Output` holds `setup.ps1 crashed: exit 139, PowerShell {version}`
- [ ] AC-2: normal failure unchanged
  - Given a `setup.ps1` that exits 1
  - When `Invoke-Setup` runs it
  - Then `Output` holds no crash line
