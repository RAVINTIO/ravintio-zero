---
title: "Backlog Entry: 0000689 - Name a GitHub Actions billing failure"
summary: "Activate, step, and queue messages name a GitHub Actions billing failure as such, with the GitHub message quoted."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000689 - Name a GitHub Actions billing failure

**Source feature:** 0000659-activate-waits-for-first-check

**Source phase:** P0

**Deferral source:** scope split from backlog entry 0000652

**Date filed:** 2026-11-30

---

## Problem

GitHub Actions can stop every job with "recent account payments have failed or your spending limit needs to be increased". Step 5 of initiative 0000041 in `claude-code-launcher` named that cause in its `Blocked:` line. The activate script and the queue print a generic failure and leave the cause to the human.

## Suggested Action

- The activate script, the step, and the queue name the billing failure and quote the GitHub message when a check reports it.

## Why Deferred

Low priority. Step 36 builds the wait for the first check, and this change needs a way to read the failure reason from a check.
