---
title: "Backlog Entry: 0000931 - The plan asks for no failure path when a change selects what a check runs"
summary: "A shard split that failed left a Bash shard with no suite, and the run passed."
status: "open"
priority: "medium"
theme: "testing"
---
# Backlog Entry: 0000931 - The plan asks for no failure path when a change selects what a check runs

**Source feature:** 0000902-powershell-suites-and-ci-duration

**Source phase:** P3 Validate and Accept

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

The pass signal paths rule in `skills/ravintio-plan/SKILL.md` covers a requirement that judges another component. It does not cover a change that selects which tests a check runs. See `plan/postmortems/2026-12-16-shard-split-failure-passed.md`.

## Suggested Action

Extend the rule to a change that selects what a check runs. Ask for one acceptance criterion where the selection itself fails.

## Why Deferred

It changes skill text, which step 26 does not edit.
