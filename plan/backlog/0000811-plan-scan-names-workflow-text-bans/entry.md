---
title: "Backlog Entry: 0000811 - Plan scan names workflow text bans"
summary: "The plan scan for a workflow edit finds suites that name the workflow file, and misses suites that ban text in it."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000811 - Plan scan names workflow text bans

**Source feature:** 0000751-ci-runs-langfuse-client-tests

**Source phase:** P2 Implement

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

The cause `piv-cause-workflow-job` in `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` says to grep for `ravintio.yml`. Step 18 added a job whose text names `eval-run`. `test-0000642-req-001-002-runner.sh` bans that text in every workflow, and it never names `ravintio.yml`. The plan scan missed it, and only the full suite found it.

The source retrospective is `plan/retrospectives/0000751-ci-runs-langfuse-client-tests-2026-12-06.md`.

## Suggested Action

Extend the cause. For a workflow edit, list the new file names, script names, and variable names that the edit adds. Grep `ravintio-zero/tests/` for each one in a `grep` of `.github/workflows`.

## Why Deferred

The step builds a CI job. A change to the plan skill is a separate feature with its own suite.
