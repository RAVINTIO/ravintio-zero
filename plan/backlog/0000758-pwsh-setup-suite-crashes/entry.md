---
title: "Backlog Entry: 0000758 - A PowerShell setup suite crashed in a baseline run"
summary: "test-0000037-req-008-non-array-hook-events.ps1 saw setup.ps1 exit 139 in one local baseline run."
status: "open"
priority: "low"
theme: "testing"
---
# Backlog Entry: 0000758 - A PowerShell setup suite crashed in a baseline run

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The baseline run on base commit 019a7576 failed 4 checks in `test-0000037-req-008-non-array-hook-events.ps1`. `setup.ps1` exited 139 with `PreToolUse` set to a string. Exit 139 marks a crash of the process. The full run on the change passed the suite, and so did CI on PR 311.

## Suggested Action

If the crash recurs, record the PowerShell version. Name the crash in the failure message.

## Why Deferred

The failure came from the base commit and did not recur.
