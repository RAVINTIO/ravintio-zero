---
title: "Backlog Entry: 0000937 - Plan lists signals for a detached process"
summary: "The contained process rule does not ask which signals the parent must pass on."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000937 - Plan lists signals for a detached process

**Source feature:** 0000903-eval-clone-isolation

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

In step 27, the runner moved each brief to its own process group. A closed terminal then left the brief running. The rule `plan-contained-process-cases` does not name signals. The record is `plan/postmortems/2026-12-16-stub-and-signal-gaps-in-the-eval-runner.md`.

The retrospective is `plan/retrospectives/0000903-eval-clone-isolation-2026-12-16.md`.

## Suggested Action

Extend `plan-contained-process-cases`: for a detached child, name each signal that the parent passes on, `SIGHUP` included.

## Why Deferred

The change edits a plan skill reference, which is outside the scope of this step.
