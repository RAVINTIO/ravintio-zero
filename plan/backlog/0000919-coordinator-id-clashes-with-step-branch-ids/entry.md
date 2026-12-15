---
title: "Backlog Entry: 0000919 - A coordinator id can clash with ids on a step branch"
summary: "The coordinator reserves from the initiative branch counter, which misses ids that an unmerged step already took."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000919 - A coordinator id can clash with ids on a step branch

**Source feature:** claude-code-launcher initiative 0000114

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

In claude-code-launcher initiative 0000114, the driver had stopped, and the coordinator filed backlog entry 0000125. It ran `reserve-id.mjs --commit` on a `feat/` branch cut from the initiative branch. That counter read 0000125.

Step 3 had already taken 0000125 and 0000126 on its own unmerged branch. After it merged the initiative branch, it renamed its entries to 0000126 and 0000127. Its ADR also clashed with the ADR of another step and moved from 0000044 to 0000045.

Source: claude-code-launcher retrospective `plan/retrospectives/0000114-ccl-knows-where-work-stands-initiative-2026-12-13.md`, initiative question 2.

## Suggested Action

Give every session of one initiative a single counter, such as the counter in the root checkout, which the driver already shares. Another option is to reserve each step's ids at activation.

## Why Deferred

The counter rules belong to the pack. The step fixed the clash itself, so delivery went on.
