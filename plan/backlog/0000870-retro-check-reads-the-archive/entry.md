---
title: "Backlog Entry: 0000870 - The retro check reads the archived chart"
summary: "At I-E Delivery, initiative-retro-check.mjs reports the initiative file as missing, because step 1 has just moved it."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000870 - The retro check reads the archived chart

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-E Delivery

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

**Source retrospective:** `plan/retrospectives/0000733-high-and-medium-backlog-initiative-2026-12-09.md`

---

## Problem

The roadmap standards run `initiative-retro-check.mjs` in delivery step 2, after step 1 moves the chart to `plan/_archive/`. With no flag, the script reads `plan/current-initiative/initiative.md` and prints `initiative-retro-check: the initiative file is missing`. On 2026-12-09 the coordinator passed `--initiative` with the archive path to get a result.

## Wanted outcome

- With no flag and no active chart, the script reads the newest archived chart with `status: delivered`.
- The standards name the `--initiative` flag in delivery step 2.

## Tests

- A suite runs the script with only an archived chart and checks that it lists the steps.

## Why Deferred

The coordinator found it at I-E Delivery of initiative 0000733.
