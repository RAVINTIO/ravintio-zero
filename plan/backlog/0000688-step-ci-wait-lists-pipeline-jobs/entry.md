---
title: "Backlog Entry: 0000688 - Step CI wait lists the pipeline jobs"
summary: "gh pr checks --watch returned green on the four early checks while the RAVINTIO Strict Pipeline jobs were not yet listed."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000688 - Step CI wait lists the pipeline jobs

**Source feature:** 0000659-activate-waits-for-first-check

**Source phase:** P4

**Deferral source:** retrospective `plan/retrospectives/0000659-activate-waits-for-first-check-2026-11-30.md`

**Date filed:** 2026-11-30

---

## Problem

On PR 295, `gh pr checks 295 --watch --fail-fast` exited 0 about 10 seconds after the push. It listed four checks: CodeQL, two `analyze` jobs, and `dependency-review`. The `RAVINTIO Strict Pipeline` run, which holds `validate-branch`, `bash-suites`, and `windows-powershell`, was still pending and listed no job. That run took 10 minutes and 13 seconds.

Rule `rm-advance-poll` waits for at least one check. One check is not the full set. A step that writes `ready` after the early exit would hand the queue a PR whose main jobs never ran.

## Suggested Action

- I-D Advance waits until the pipeline run for the PR head has finished before it writes `ready`. It can read `gh run list --branch {branch} --json name,status,conclusion` or wait for a named job such as `validate-branch`.
- The activate script gets the same wait if the activation PR runs the pipeline.

## Why Deferred

Step 36 builds only the first-check wait in `initiative-activate.mjs`. The step CI wait lives in the roadmap standards and the ship skill.
