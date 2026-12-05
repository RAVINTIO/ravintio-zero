---
title: "Postmortem: 2026-12-05 - Hook block rule rework"
summary: "Two reworks of one requirement: unlisted row count pins, and a route that could lift its own block."
status: "closed"
---
# Postmortem: 2026-12-05 - Hook block rule rework

**Trigger:** P2 self-correction
**Feature:** 0000736-never-reword-past-a-guard
**Date:** 2026-12-05

## Summary

The full suite failed two suites that count exception stop rows. The P3 security review then found that the new route rule let a step edit a design to lift a block. Neither fault reached the initiative branch.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:17:47Z | The plan closed with no row count suite in the impact table | `plan/current/build-log.md`, `Complete: P1` |
| 2026-12-05T02:24:07Z | The full suite reported three failed suites, two of them from the new row | `plan/current/build-log.md`, `Tests run: full suite` and `Rework:` lines |
| 2026-12-05T02:25:09Z | The security review fix excluded design, hook, and setting edits from a route | `plan/current/build-log.md`, second `Rework:` line, and `plan/current/security-report.md` S-001 |

First missed chance to catch it: the P1 Test impact scan, which greps for a file name and not for a section heading

## 5 whys

1. The full suite failed two suites after the unit was green.
2. The unit ran only the suites that the impact table listed, and the table lacked these two.
3. The scan cause for a reference file says to grep for the file name.
4. Both suites read the table by its section heading, so neither names the file.
5. No scan cause covers a suite that reads or counts a section.

For the second rework, the rule permitted any route that a block message names. No plan step reads that other text and states what the permission must exclude.

**Gap:** the plan skill's impact scan has no cause for section readers, and no step that checks a permission against the text it points to

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Update both row pins, and exclude design, hook, and setting edits from a route | done | step 3 | `src/ravintio-zero/` | the two pinned suites and `test-0000736-req-001-hook-block-rule.sh` | feat/0000736-never-reword-past-a-guard |
| preventive | Check a new permission against the text it points to | filed | backlog | `plan/backlog/` | review at pickup | 0000757 |
| detective | Add a scan cause for suites that read or count a section | filed | backlog | `plan/backlog/` | review at pickup | 0000760 |
