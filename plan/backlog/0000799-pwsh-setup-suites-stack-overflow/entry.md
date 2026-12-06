---
title: "Backlog Entry: 0000799 - PowerShell setup suites stopped once with a stack overflow"
summary: "Four setup.ps1 suites failed with a stack overflow in one full local run, and passed when run again."
status: "open"
priority: "low"
theme: "testing"
---
# Backlog Entry: 0000799 - PowerShell setup suites stopped once with a stack overflow

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

One full suite run on macOS with PowerShell 7.6.8 failed these suites, and each printed `Stack overflow.`:

- `test-0000036-req-004-setup-ps1-flags.ps1`
- `test-0000036-req-004-setup-ps1-install.ps1`
- `test-0000037-req-008-non-array-hook-events.ps1`
- `test-0000038-req-001-002-ps1-hook-filter.ps1`

All four passed when run again in a clean clone. The same day, a full run on base commit 09b69a00 passed. The step changed neither `setup.ps1` nor these suites. The cause is unknown.

## Suggested Action

Repeat the four suites under load and capture the PowerShell trace. If the fault sits in PowerShell itself, record the version and the workaround.

## Why Deferred

The step does not touch the PowerShell setup, and the cause needs its own investigation.
