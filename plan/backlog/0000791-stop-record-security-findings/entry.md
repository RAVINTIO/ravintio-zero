---
title: "Backlog Entry: 0000791 - Open security findings on the driver stop record"
summary: "The security review of the stop record left two medium and four low findings open."
status: "open"
priority: "medium"
theme: "initiative-tooling"
---
# Backlog Entry: 0000791 - Open security findings on the driver stop record

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The security review of `step-stops.mjs` left these findings open:

- S-001, medium: `saveRecord` can throw from its cleanup, so the driver can exit and lose the stop.
- S-002, medium: any new final `Resolved:` line earns an uncounted resume. A step can get 8 sessions in a driver run, not 3.
- S-003, low: a folder at the record path, or a deleted or malformed record, loses the stop between driver runs.
- S-004, low: a held stop can clear from the archived log of an older attempt.
- S-005, low: the comment pattern is slow on many unclosed comments and can overflow on a very large one.
- S-006, low: the driver reads the whole log on each stream event with no size cap.

## Suggested Action

Make the save path unable to throw, and report a failed save. Require a recorded stop before an uncounted resume, or record the wider cap as a decision. Cap the log size and bind the record to its log.

## Why Deferred

No finding is critical or high. REQ-002 allows the S-002 behaviour, so a change needs its own design decision.
