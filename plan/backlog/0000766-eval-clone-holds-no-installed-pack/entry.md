---
title: "Backlog Entry: 0000766 - An eval clone holds no installed pack"
summary: "Git ignores .claude/ and CLAUDE.md, so a brief clone holds no skill or hook for the pipeline that the runner scores."
status: "open"
priority: "high"
theme: "eval"
---
# Backlog Entry: 0000766 - An eval clone holds no installed pack

**Source feature:** 0000734-eval-scores-own-run

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-zero/scripts/eval-run.mjs` clones the source repo for each brief. In this repo git ignores `.claude/` and `CLAUDE.md`. The clone therefore holds no installed skill, hook, or project instruction. The brief prompt asks for a pipeline run that the session cannot load as skills. A score from such a run does not measure the skill under test.

## Suggested Action

Run the pack setup inside each clone before the brief starts, then merge the sandbox settings that the runner writes. Check that the skill under test comes from the commit that `--ref` names.

## Why Deferred

The chart scoped step 1 to entries 0000722 and 0000724. Setup writes hooks and settings, so it needs its own design for how it meets the sandbox.
