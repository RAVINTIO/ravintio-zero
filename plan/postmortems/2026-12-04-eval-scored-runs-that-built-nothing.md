---
title: "Postmortem: 2026-12-04 - Eval scored runs that built nothing"
summary: "Two paid live evaluations scored brief runs that wrote no file, because the runner read a run folder that each clone already held."
status: "open"
---
# Postmortem: 2026-12-04 - Eval scored runs that built nothing

> Path: `plan/postmortems/2026-12-04-eval-scored-runs-that-built-nothing.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** Blocked stop
**Feature:** 0000643-langfuse-skill-evaluation
**Date:** 2026-12-04

## Summary

The P3 human stop asked for a live evaluation. It passed on exit code, but no brief run built anything. The scores described the run folder of step 30, and two live runs cost 6.33 USD.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-04T03:23:06Z | The first live run started, and each session stopped at P0 | `claude-output.txt` in the run output folder |
| 2026-12-04T03:43:54Z | The run reported 100 for each brief | `plan/current/build-log.md`, first `Resolved:` line under P3 |
| 2026-12-04T04:39:51Z | The second live run started, and each session stopped at P0 | `claude-output.txt` in the run output folder |
| 2026-12-04T04:45:55Z | The run exited 0 and reported 80 for each brief | `plan/current/build-log.md`, second `Resolved:` line under P3 |

First missed chance to catch it: the first live run. Its pass line named the exit code and the scores, and no check read what a brief had built.

## 5 whys

1. A brief that built nothing received a score.
2. The runner fell back to `plan/current` when the run made no new archive folder.
3. The fallback checks that a build log exists, and not that the brief run wrote it.
4. The runner tests use a stub command in a repo that holds no earlier run.
5. No test or standard requires the evaluation to prove that its input comes from the run under test.

**Gap:** No test runs the evaluation on a repo that already holds a run folder.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Score only a run folder that the brief run wrote, and settle permissions and isolation for a brief | filed | pack maintainer | `ravintio-zero/scripts/eval-run.mjs` | A test with an inherited run folder and a command that writes nothing | 0000722 |
| preventive | Add the inherited run folder case to the runner tests | filed | pack maintainer | `ravintio-zero/tests/` | The same test fails before the fix | 0000722 |
| detective | Warn the reader to check `claude-output.txt` before trusting a score | done | step 30 | `docs/langfuse-local-install.md` | Docs edit pass | the commit that adds this record |
