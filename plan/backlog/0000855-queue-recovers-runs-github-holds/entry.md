---
title: "Backlog Entry: 0000855 - Queue recovers runs GitHub holds"
summary: "The merge queue stops when GitHub holds the CI runs of its version commit in the queued state, and it never starts them again."
status: "open"
priority: "medium"
theme: "initiative-merge-queue"
---
# Backlog Entry: 0000855 - Queue recovers runs GitHub holds

**Source feature:** 0000100-copy-and-paste-in-the-tui (claude-code-launcher initiative 0000096)

**Source phase:** I-D Advance

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-07

---

## Problem

The merge queue pushed the version commit for PR #78 at 19:13 on 2026-12-07. GitHub created both workflow runs and held them in `queued`. They never reached a runner, and no check appeared on the PR. The queue waited 600 seconds and stopped with `merge-queue: no CI checks appeared on PR #78 within 600s`.

The runs stayed queued for 4.5 hours. `gh run cancel`, the force-cancel API, and `gh run rerun` all refused them. GitHub's status page showed Actions as operational. An empty commit on the branch started new runs at once, and they passed in about a minute.

## Suggested Action

When no check appears within the wait, have the queue list the runs for the head commit. If each run still reads `queued`, push one empty commit to the step branch and wait again, once. Stop only if the second wait also fails, and name the held run ids in the stop line.

The check: a queue test with a fake `gh` that reports only queued runs sees one empty commit and a second wait.

## Why Deferred

Found during a claude-code-launcher initiative run. The fix belongs in the pack.
