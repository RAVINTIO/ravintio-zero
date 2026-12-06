---
title: "Postmortem: 2026-12-06 - Step PR conflicts on shared lists"
summary: "P4 stopped when the step PR conflicted with the initiative branch in a flow doc and a manifest list."
status: "closed"
---
# Postmortem: 2026-12-06 - Step PR conflicts on shared lists

**Trigger:** Blocked stop
**Feature:** 0000737-driver-live-stops-and-resumes
**Date:** 2026-12-06

## Summary

P4 stopped because PR #319 conflicted with the initiative branch. The conflicts included `docs/how-zero-works.md` and both `component.yml` copies. The step waited about 16 hours for a decision.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T05:43:26Z | The first of several other steps merged an edit to the flow doc or the manifest | commit 34ce4878 |
| 2026-12-05T10:12:53Z | The step stopped on the PR conflict | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Blocked:` line |
| 2026-12-06T02:19:45Z | The human approved a merge that keeps the lines of both sides | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Resolved:` line, and commit d3596b93 |
| 2026-12-06T02:20:53Z | The step merged the initiative branch | commit 8a61d94d |

First missed chance to catch it: the chart, which set the lanes of steps that edit the same lists.

## 5 whys

1. P4 stopped because PR #319 conflicted with the initiative branch.
2. This step and other steps edited the same numbered list and the same one-line script list.
3. Steps in different lanes ran at once, and the docs check makes a step edit the flow doc.
4. The chart sets lanes without the forced doc and manifest edits.
5. Neither the chart nor the shared file list covers these two files.

**Gap:** the chart and the merge queue do not handle edits to shared lists in the flow doc and the manifest

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Merge the initiative branch and keep the lines of both sides | done | step 4 | the step branch | no conflict marker remains | 8a61d94d |
| preventive | Make the chart read the forced doc edits, or let the queue resolve the list conflict | filed | backlog | `plan/backlog/` | review at pickup | 0000792 |
| detective | none, because the step already found the conflict as soon as it raised the PR | none | none | none | none | none |
