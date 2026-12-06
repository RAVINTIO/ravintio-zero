---
title: "Backlog Entry: 0000817 - Require the Langfuse client check"
summary: "The eval-langfuse-client job is not a required check, so a red run does not block a merge on GitHub."
status: "open"
priority: "low"
theme: "eval"
---
# Backlog Entry: 0000817 - Require the Langfuse client check

**Source feature:** 0000751-ci-runs-langfuse-client-tests

**Source phase:** P2 Implement

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-06

---

## Problem

The `eval-langfuse-client` job in `.github/workflows/ravintio.yml` runs the real Langfuse client tests. The branch rules do not name it as a required check. If it fails, GitHub still allows the merge.

## Suggested Action

A repository admin adds `eval-langfuse-client` to the required checks. Record it in `src/ravintio-zero/docs/main-ruleset.md` and the matching check in `github-settings.mjs`.

## Why Deferred

Only an admin can change the branch rules. The scope of feature 0000751 leaves it out.
