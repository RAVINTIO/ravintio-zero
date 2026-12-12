---
title: "Backlog Entry: 0000868 - The setup doctor allows repo instructions in skills"
summary: "The doctor reports three installed skills as different from the pack, when setup only added the repo instructions."
status: "open"
priority: "low"
theme: "setup"
---
# Backlog Entry: 0000868 - The setup doctor allows repo instructions in skills

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-D Advance

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

**Source retrospective:** `plan/retrospectives/0000733-high-and-medium-backlog-initiative-2026-12-09.md`

---

## Problem

On 2026-12-09 at 06:13, the coordinator ran `ravintio-zero/setup.sh claude-code --strict-orchestrator` and then `--doctor`. The doctor printed `FAIL skill ... differs from the pack (SKILL.md). Rerun setup` for `ravintio-orchestrator`, `ravintio-refresh-setup`, and `ravintio-ship`. The only differences were the blocks between the `ravintio-overrides:instructions` markers that setup itself adds.

A rerun cannot clear the report, so the doctor sends the reader in a loop.

## Wanted outcome

- The doctor removes the repo instruction block before it compares a skill with the pack.
- A real difference outside that block still fails.

## Tests

- A suite installs a skill with a repo instruction and checks that the doctor passes.
- A suite edits a line outside the block and checks that the doctor fails.

## Why Deferred

The coordinator found it at a `Restart: Setup:` stop. The report caused no wrong action.
