---
title: "Postmortem: 2026-12-06 - Codex real run ended at the usage limit"
summary: "A blameless record of why the real Codex run left four criteria not verified, and the actions that close the gap."
status: "open"
---
# Postmortem: 2026-12-06 - Codex real run ended at the usage limit

> Path: `plan/postmortems/2026-12-06-codex-real-run-ended-at-usage-limit.md`. Written by `ravintio-postmortem`.

**Trigger:** human request
**Feature:** 0000752-codex-real-run
**Date:** 2026-12-06

## Summary

Step 19 planned a real Codex run to check four hook criteria. The trial ended at the 5-hour usage limit before a merge attempt, so no run verified any criterion. The human passed the step and deferred the check.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T07:06:19Z | `--prepare` built the workspace with no model call, and the step asked for a trust record | `plan/current/build-log.md`, the `Prepare run` and `Question:` lines |
| 2026-12-06T13:04:18Z | The human reported a trial. Codex took a feature from P0 to P4 and stopped at the usage limit before a merge attempt. | `plan/current/build-log.md`, the `Resolved:` line |
| 2026-12-06T13:04:18Z | The human passed the step and deferred the real run | commit 924293b6 |

First missed chance to catch it: the P1 plan for 0000640 and entry 0000699. Neither sized the run against the usage window, and neither offered a short direct check of the hooks.

## 5 whys

1. The real run did not show a hook refusal.
2. The run used a full pipeline feature, and the usage window ended first.
3. The only documented route to the criteria was a pipeline run in a trusted repo.
4. Entry 0000699 gave no cost target and no short route for a hook check.
5. The pack has no standard that sizes a real-model check against the usage limit.

**Gap:** a real-model check has no cost or size limit in the entry template or the plan rules.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Run the four criteria on a later build as a short direct task | filed | pack maintainer | `plan/backlog/` | the e2e script passes with and without a trust record | 0000846 |
| preventive | Cut the input tokens of a run so a real run fits one usage window | filed | pack maintainer | `plan/backlog/` | a run cost measure in the build report | 0000844 |
| detective | Fix the fresh-project setup gaps that the trial found | filed | pack maintainer | `plan/backlog/` | a suite that runs setup in a fresh repo and commits | 0000845 |
