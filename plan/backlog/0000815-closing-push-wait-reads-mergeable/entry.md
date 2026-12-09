---
title: "Backlog Entry: 0000815 - The closing push wait reads mergeable"
summary: "A conflicting PR starts no workflow, so the closing push wait and pipeline-wait.mjs wait for a run that never comes."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000815 - The closing push wait reads mergeable

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

Source postmortem: `plan/postmortems/2026-12-06-closing-push-ran-no-ci-on-a-conflict.md`

---

## Problem

Steps 16 and 17 merged into the initiative branch after the first CI run of PR #324. The closing push then conflicted, and GitHub started no workflow. Rule `rm-advance-mergeable` reads `mergeable` before the first check poll only. The closing wait in item 7 never rereads it, and `pipeline-wait.mjs` never reads it. The wait ran for 60 minutes with no run.

## Suggested Action

- Add a line to item 7 of I-D Advance. Before the closing wait, run `gh pr view {n} --json mergeable`. On `CONFLICTING`, merge the initiative branch and push again.
- Make `pipeline-wait.mjs` read `mergeable` while no run lists for the head. It stops with `pipeline-wait: failed` on `CONFLICTING`.

## Why Deferred

The step already used its design for the wait. The fix needs a rule edit and a script change with their own tests.
