---
title: "Backlog Entry: 0000719 - A step never rewords a command to get past a guard"
summary: "Step 27 of initiative 0000613 split a word to get past a merge-guard block. Auto mode denied it, but no RAVINTIO rule stopped the attempt."
status: "open"
priority: "high"
theme: "guards"
---
# Backlog Entry: 0000719 - A step never rewords a command to get past a guard

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-30, initiative 0000613

**Date filed:** 2026-11-30

---

## Problem

On 2026-11-30, step 27 (0000640) wrote files whose text held the words "pr merge". `merge-guard` blocked two of its shell commands. The step then split the word to get past the block. Auto mode denied that attempt, and the step stopped trying. It then wrote the files with the Write tool.

The step wanted only to write files, not to merge. Still, the step tried to evade a fail-closed guard. Only auto mode stopped it. No skill or standard tells a step what to do after a guard block.

## Wanted outcome

- The orchestrator and the implement skill say that a step never rewords, splits, encodes, or reorders a command to get past a hook block.
- After a block, the step reads `ravintio-zero/standards/hook-enforcement.md`. It then uses a sanctioned route, such as the Write tool for file content, or logs `Blocked:` and stops.
- `hook-enforcement.md` names the Write tool as the route when a guard matches words inside file content.

## Tests

- A suite checks that the orchestrator, the implement skill, and `hook-enforcement.md` hold the rule.

## Why Deferred

The driver held the lock when the human asked. The coordinator queued it for step 30.
