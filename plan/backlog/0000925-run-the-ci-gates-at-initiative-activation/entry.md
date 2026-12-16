---
title: "Backlog Entry: 0000925 - Run the CI gates at initiative activation"
summary: "I-B Activate runs no CI gate, so an inherited failure stops each step PR."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000925 - Run the CI gates at initiative activation

**Source feature:** 0000134-scheduled-vulnerability-check

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

Advisory GO-2026-7038 failed the `gates` job on PR 96 in the `ccl` repo. The step stopped for three days. Every step PR inherits such a failure, because I-B Activate runs no gate on the new initiative branch. The source is `ccl` backlog entry 0000128.

## Suggested Action

At I-B Activate, run the project's CI gates, such as `govulncheck ./...`, on the new initiative branch. If a gate fails, print `Blocked:`, start no driver, and name the owner of the fix. The observable condition: activate on a branch with a failing gate prints `Blocked:` and starts no driver.

## Why Deferred

The activate stage lives in the pack, and the `ccl` step cannot change it. The `ccl` step adds a scheduled run instead.
