---
title: "Postmortem: 2026-11-29 - PR 270 known-file list and stale index"
summary: "A new helper missed the runner's known-file list, and a conflict fix left the backlog index stale, so CI failed twice on PR 270."
status: "closed"
---
# Postmortem: 2026-11-29 - PR 270 known-file list and stale index

> Path: `plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000615-queue-refuses-unarchived-plan
**Date:** 2026-11-29

## Summary

PR #270 failed CI twice. First, `test-0000036-req-001-003-runner.sh` reported `Undiscovered file: helpers/queue-archive.sh`, because the helper was not in the `KNOWN_NON_SUITES` list. The chart then stopped the step, since `**Step CI fixes:**` was `stop`. After the human set it to `allowed`, the merge of the initiative branch conflicted in `plan/backlog/index.md`. The conflict fix left the index stale, and `validate-branch` and one shard 3 suite failed.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T09:49 | CI failed in shard 4 and the step wrote the `Blocked:` line | build log, `I-D Advance: Blocked` line |
| 2026-11-29T10:46:28Z | The human's chart change merged to the initiative branch | commit 23392f41 |
| 2026-11-29T10:47:09Z | The agent merged the initiative branch, and the index conflicted | commit 25dad692 |
| 2026-11-29T10:47:16Z | The first conflict fix failed on BSD `sed` and committed the markers | commit 25dad692, then e62a04a8 |
| 2026-11-29T10:47:17Z | The helper joined the known-file list in both trees | commit 0f36b61c |
| 2026-11-29T10:47:37Z | `validate-branch` printed `plan/backlog/index.md is stale` | CI run 46254038344, job `validate-branch` |
| 2026-11-29T10:57:39Z | The index was regenerated with `backlog-index.mjs` | commit ccd8ab9c |

First missed chance to catch it: the local run of `run-tests.sh` for the known-file list, and `backlog-index.mjs --check` after the conflict fix. The step ran neither before the push.

## 5 whys

1. CI failed on the runner suite, then on the index check.
2. The new helper had no known-file entry, and the merged index did not match a fresh run.
3. The unit that added `helpers/queue-archive.sh` did not run the full pre-flight, and the conflict fix hand-edited a generated file.
4. No rule links "add a file under `tests/`" to the known-file list, and the index conflict has no documented fix.
5. The ship skill's pre-push checks omit the runner pre-flight and `backlog-index.mjs --check`.

**Gap:** The pre-push checks do not run the runner pre-flight or the index check, and the merge-conflict guidance does not say to regenerate `plan/backlog/index.md`.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Add the helper to both known-file lists and regenerate the index | done | step 2 | `ravintio-zero/tests/run-tests.sh`, `plan/backlog/index.md` | CI on the PR head | 0f36b61c, ccd8ab9c |
| preventive | Tell steps to regenerate `plan/backlog/index.md` on a merge conflict, never hand-edit it | filed | backlog | `ravintio-zero/standards/roadmap-standards.md` | A conflict test | 0000666 |
| detective | none, because shard 3 and `validate-branch` found both faults in under 5 minutes | none | none | none | none | none |
