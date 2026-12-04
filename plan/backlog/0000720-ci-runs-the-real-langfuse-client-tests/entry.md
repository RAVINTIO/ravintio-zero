---
title: "Backlog Entry: 0000720 - CI runs the real Langfuse client tests"
summary: "CI installs no package, so the stub server tests that run the real Langfuse client skip there."
status: "open"
priority: "medium"
theme: "eval"
---
# Backlog Entry: 0000720 - CI runs the real Langfuse client tests

**Source feature:** 0000643-langfuse-skill-evaluation

**Source phase:** P3 Validate

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

---

## Problem

`test-0000643-req-007-rejected-upload.sh` holds tests that run `scripts/eval-langfuse/sdk.mjs` against a stub server. They run only if `npm ci` has filled the package folder. CI installs no package, so a package upgrade that breaks `sdk.mjs` passes CI.

## Suggested Action

Add a CI job that runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse` and then that suite. The job needs no key and calls no model.

## Why Deferred

A new CI job that installs packages needs its own supply-chain decision.
