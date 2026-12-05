---
title: "Postmortem: 2026-12-05 - A Blocked line printed absolute paths"
summary: "A logging rule in the requirement had no test case, so the first green code broke it."
status: "open"
---
# Postmortem: 2026-12-05 - A Blocked line printed absolute paths

> Blameless: a cause names a gap in a process, check, standard, or tool.

**Trigger:** P2 self-correction
**Feature:** 0000739-status-warns-uncommitted-entries
**Date:** 2026-12-05

## Summary

The renumber helper passed raw error text into its `Blocked:` line, so the line held absolute paths. REQ-002 allows folder and file names only. The run fixed it before the pull request.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:36:22Z | The REQ-002 cases were red, with no case for a lock or permission failure | build log `RED: REQ-002`, commit `4df3a274` |
| 2026-12-05T04:42:36Z | The code passed every case | build log `GREEN: REQ-002`, commit `0186d74a` |
| 2026-12-05T04:43:59Z | A review that read the code found the raw paths and four paths with no case | build log `Done: REQ-002 reviewer` |
| 2026-12-05T04:57:49Z | The run logged the rework | build log `Rework: REQ-002` |
| 2026-12-05T05:01:17Z | The fix was green | commit `a6d9e93f`, build log `GREEN: REQ-002` |

First missed chance to catch it: the test phase, which built its cases from the acceptance criteria.

## 5 whys

1. A `Blocked:` line printed absolute paths.
2. The entry point passed the raw message of a thrown error to the output.
3. No test ran a failure that carries a path in its message.
4. The logging rule sat in the `Input Validation` list of the requirement, outside the acceptance criteria.
5. The test writer skill asks for a case for each requirement, and no rule asks for a case for each `Input Validation` line.

**Gap:** no rule maps each `Input Validation` line of a requirement to a test case.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Print root-relative paths in each `Blocked:` line, and add cases for the four paths | done | step 6 | `ravintio-zero/scripts/backlog-uncommitted.mjs` | `test-0000739-req-001-002-uncommitted-entries.sh` | `a6d9e93f` |
| preventive | Require a test case for each `Input Validation` line of a requirement | filed | pack maintainer | `ravintio-zero/skills/ravintio-test-writer/SKILL.md` | a suite that reads the rule | 0000778 |
| detective | none, because the same rule makes the test phase find the fault | none | none | none | none | none |
