---
title: "Backlog Entry: 0000666 - scan size cap in one helper"
summary: "Seven suites each hold the scan size cap, so every new cause edits seven suites in two trees."
status: "open"
priority: "low"
theme: "tests"
---
# Backlog Entry: 0000666 - scan size cap in one helper

**Source feature:** 0000620-scan-cause-anchor-edits

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Seven suites hold the same scan size cap as a literal number. `test-0000383-req-001-005`, `test-0000567-req-001-002`, `test-0000568-req-001`, `test-0000569-req-001`, `test-0000570-req-001`, `test-0000571-req-001`, and `test-0000577-req-001` each count the scan lines against it. Each new cause edits all seven suites in both test trees, which is 14 files.

## Wanted outcome

The cap lives in one helper that every suite reads. A new cause edits one number. A test checks that no suite holds a literal scan cap.

## Suggested Action

Add the cap to `helpers/assert.sh` or a new helper. Replace the seven literals with a read of it. Add a test that greps the suites for `-le` against the scan line count.

## Why Deferred

The change rewrites seven suites and adds a guard test. It needs its own plan and test.

## Source retrospective

`plan/retrospectives/0000620-scan-cause-anchor-edits-2026-11-29.md` lists this entry under Actions.
