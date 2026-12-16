---
title: "Backlog Entry: 0000930 - A new suite misses the repo style checks"
summary: "The New test file scan cause does not name the grep -q style suite or the brand guard."
status: "open"
priority: "medium"
theme: "test-discipline"
---
# Backlog Entry: 0000930 - A new suite misses the repo style checks

**Source feature:** 0000901-suite-fixes

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

A new suite in 0000901 broke two repo-wide checks. The brand guard stopped a push, and `test-0000639-req-001-grep-q-pipefail-style.sh` failed the full run. The New test file cause in `test-impact-causes.md` names neither check.

An edit to a step of `docs/how-zero-works.md` also broke its trace pin. The Living doc edit cause names that fixture only for rule anchors.

## Suggested Action

Add both checks to the New test file cause, with no new line. State that the unit runs them before its commit. Make the Living doc edit cause cover traced doc steps.

## Why Deferred

The scan text change in this run has its own requirement, which does not cover this.
