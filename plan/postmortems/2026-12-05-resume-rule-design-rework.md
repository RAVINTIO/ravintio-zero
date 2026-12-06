---
title: "Postmortem: 2026-12-05 - Resume rule design rework"
summary: "The design of the resume rule changed in discovery, because the first rule did not fit the shape of a real build log."
status: "closed"
---
# Postmortem: 2026-12-05 - Resume rule design rework

**Trigger:** P2 self-correction
**Feature:** 0000737-driver-live-stops-and-resumes
**Date:** 2026-12-05

## Summary

The design of the uncounted resume rule needed a rework before P0 closed. A real build log ends with the summary table, so the rule reads the lines that a session added. No code carried the first rule.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:23:45Z | The design changed the resume rule to read added lines | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Rework: design` line |
| 2026-12-05T05:22:01Z | Review found that the summary table still hid a final resolve line | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Rework: REQ-002` line |

First missed chance to catch it: the backlog entry pickup, which can compare a proposed rule with the build log template.

## 5 whys

1. The design of the resume rule needed a rework.
2. The first rule did not fit a build log that ends with the summary table.
3. The rule described the end of a record without its real layout.
4. Nothing asks for the record template to be read when a rule depends on its layout.

**Gap:** no cause or step asks for a rule on a pipeline record to be checked against the record template

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Read the lines that a session added, and not the end of the file | done | step 4 | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/design.md` | the design confirmation | 354299b4 |
| preventive | Ask for fixtures made from the real record template | filed | backlog | `plan/backlog/` | review at pickup | 0000797 |
| detective | none, because the P0 review found the fault before any code | none | none | none | none | none |
