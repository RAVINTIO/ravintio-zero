---
title: "Backlog Entry: 0000791 - Four PowerShell suites overflowed the stack in a baseline run"
summary: "Four .ps1 suites printed Stack overflow in one local baseline run and passed in the next run."
status: "open"
priority: "low"
theme: "testing"
---
# Backlog Entry: 0000791 - Four PowerShell suites overflowed the stack in a baseline run

**Source feature:** 0000744-runner-named-suites

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The baseline run on base commit 94f09830 failed these suites, and each printed `Stack overflow`:

- `test-0000040-req-002-003-ps1-shape-check.ps1`
- `test-0000151-req-004-prune-retired-hooks.ps1`
- `test-0000151-req-005-setup-write-error-line.ps1`
- `test-0000151-req-008-quiet-test-output.ps1`

The next full run on the same machine passed all four. Several steps ran suites at once during the baseline run.

## Suggested Action

Record the `pwsh` version and rerun the four suites under load. If the crash recurs, name it in the failure message. Entry 0000758 records a similar `pwsh` crash.

## Why Deferred

Step 11 changes the Bash runner. The crash came from the base commit.
