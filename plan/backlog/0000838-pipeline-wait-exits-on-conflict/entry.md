---
title: "Backlog Entry: 0000838 - The pipeline wait exits at once on a conflicting PR"
summary: "Step 15's pipeline-wait.mjs waited its full hour on PR 324, which conflicted, so no CI run could start."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000838 - The pipeline wait exits at once on a conflicting PR

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P4

**Deferral source:** coordinator finding on 2026-12-06, initiative 0000733

---

## Problem

At 03:53 on 2026-12-06, step 15 started `pipeline-wait.mjs` on PR #324. Step 16 had merged at 03:43, so the PR conflicted, and GitHub started no workflow. The wait ran to its 3600-second limit. Step 15 lost about an hour before it merged the initiative branch. Its postmortem is `plan/postmortems/2026-12-06-closing-push-ran-no-ci-on-a-conflict.md`.

## Wanted outcome

- `pipeline-wait.mjs` reads `mergeable` on each poll and exits 2 on `CONFLICTING` with a line that names the PR.
- The ship skill tells the step to merge the initiative branch on that exit and push again.

## Tests

- A suite feeds the wait a PR that reads `CONFLICTING` and checks exit 2 within one poll.

## Why Deferred

The coordinator found it while step 15 waited.
