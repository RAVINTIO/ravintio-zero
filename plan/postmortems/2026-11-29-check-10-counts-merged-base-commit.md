---
title: "Postmortem: 2026-11-29 - check 10 counts a merged base commit"
summary: "Check 10 of the build-log check counted a base commit that arrived through a merge, so it blocked a step that logged its P2 start in order."
status: "closed"
---
# Postmortem: 2026-11-29 - check 10 counts a merged base commit

> Path: `plan/postmortems/2026-11-29-check-10-counts-merged-base-commit.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** Blocked stop
**Feature:** 0000628-scan-cause-renumbered-list
**Date:** 2026-11-29

## Summary

At 21:13 check 10 reported that the P2 Start was later than the first artifact commit. The commit came from a merge of the initiative branch, so the step had not worked early. The queue item chose to fix the check.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T20:24:32Z | A commit dated before the P2 start reached the branch through a merge of the initiative branch. | `git log` of the branch, commit `f6ff6c1a` |
| 2026-11-29T20:25:39Z | The step logged the P2 Start. | `plan/current/build-log.md`, P2 block |
| 2026-11-29T21:13Z | Check 10 reported the P2 Start as late and stopped the step. | queue item `step-15-check-10-base-merge` |
| 2026-11-29T21:38Z | The check now reads the first-parent line without merges, and a two-fixture suite pins it. | commit `52e63c14` |

First missed chance to catch it: the 0000576 change. Its suite had no fixture with a merge of a base commit.

## 5 whys

1. Check 10 stopped a step that logged its P2 start in order.
2. The check took the oldest commit after the commit that added the log, and a merged base commit was the oldest.
3. The check lists `added..HEAD` with no limit to the step's own commits.
4. The 0000576 suite had no case for a branch that merges its base.
5. No standard says that a phase check must ignore commits that arrive through a merge.

**Gap:** check 10 and its suite assumed a linear branch, and the initiative merge flow makes branches non-linear.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Check 10 lists the first-parent line without merges. | done | step 15 | `ravintio-zero/scripts/build-log-check.mjs` | `test-0000628-req-002-check-10-base-merge.sh` | 52e63c14 |
| preventive | none, because check 13 uses the same range and the step reports it to the human for a separate entry. | none | none | none | none | none |
| detective | A regression suite runs a merged base commit and an own early commit. | done | step 15 | `ravintio-zero/tests/test-0000628-req-002-check-10-base-merge.sh` | the suite itself | 52e63c14 |
