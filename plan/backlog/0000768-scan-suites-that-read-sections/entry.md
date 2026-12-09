---
title: "Backlog Entry: 0000768 - The impact scan misses suites that read a section"
summary: "A suite that reads a skill section by its heading names no file, so a grep for the file name misses it."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000768 - The impact scan misses suites that read a section

**Source feature:** 0000736-never-reword-past-a-guard

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Step 3 of initiative 0000733 added a row to the exception stops table. Two suites count those rows. `test-0000042-req-011-exception-stop-records-and-redaction.sh` and `test-0000151-req-014-chart-clarity-and-dependency-stop.sh` read the table through the section heading. The cause `piv-cause-reference-edit` says to grep for the file name, so the plan listed neither suite. The full suite found both in P2.

## Suggested Action

Extend the reference file edit cause in `test-impact-causes.md`. For each edited section, grep the tests for `orch_section` with its heading. For an added table row or list item, also grep for suites that count them.

## Why Deferred

The fix changes the plan skill, outside the scope of the hook block rule.
