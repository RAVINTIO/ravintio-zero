---
title: "Postmortem: 2026-11-29 - driver header line pin"
summary: "The driver header grew by six lines and pushed the Summary text past the first 200 lines that a suite reads, so one CI shard failed."
status: "closed"
---
# Postmortem: 2026-11-29 - driver header line pin

> Path: `plan/postmortems/2026-11-29-driver-header-line-pin.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000622-restart-refreshes-stale-worktree
**Date:** 2026-11-29

## Summary

CI shard 4 failed `test-0000511-req-001-003-stop-summary.sh`. The suite reads only the first 200 lines of `initiative-run.mjs` for the text `I-C Run: Summary:`. The REQ-002 header comment pushed that text from line 196 to line 202.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T20:42:15Z | REQ-002 went GREEN with a seven-line header comment | build log, `GREEN: REQ-002` line |
| 2026-11-29T21:05:14Z | Shard 4 printed `FAIL: REQ-003 AC-1: the driver header names the Summary lines` | CI run 46309852135, job `bash-suites shard 4` |
| 2026-11-29T21:10:00Z | The step cut the header comment to four lines | `ravintio-zero/scripts/initiative-run.mjs` |

First missed chance to catch it: the P2 impact suites. The plan's Output order cause matched printed lines but not the header line position.

## 5 whys

1. The 0000511 suite failed in CI shard 4.
2. The suite reads `sed -n 1,200p` of the driver and the text sat at line 202.
3. The step added six header lines above that text.
4. The Test impact scan found no suite that pins a line position in a file the step edits.
5. The scan has no cause for a line-position pin, and the full suite ran only in CI.

**Gap:** The Test impact scan has no cause that greps for `sed -n` line ranges on an edited file.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Cut the header comment to four lines so the text sits at line 199 | done | step 9 | `ravintio-zero/scripts/initiative-run.mjs` | `test-0000511-req-001-003-stop-summary.sh` passes in both trees | this PR |
| preventive | Add a Test impact cause for a line-range pin: grep the tests for `sed -n` on each edited file | filed | backlog | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | A suite on the new cause | 0000676 |
| detective | none, because the CI shard run found the failure in 4 minutes | none | none | none | none | none |
