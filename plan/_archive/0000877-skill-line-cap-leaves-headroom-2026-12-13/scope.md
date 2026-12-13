---
title: "Scope - Skill line cap leaves headroom"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Skill line cap leaves headroom

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Version:** 0.212.0

## In Scope

- Move the changelog template, build assessment, PR step, main-PR rules, and initiative rules from `ravintio-ship/SKILL.md` to `ravintio-ship/references/ship-steps.md`.
- Move the Documentation section and the dispatch sections from `ravintio-implement/SKILL.md` to two files under `ravintio-implement/references/`.
- Leave a pointer line and a Pack Index in each edited skill.
- Add a plan rule that records the free lines under the cap, with a test.
- Add a headroom test that holds the skill total at 1600 lines or fewer.

## Out of Scope

- Raising the 1720 cap.
- Rewording any moved rule or removing any rule anchor.
- Moving text from `ravintio-validate-and-accept`, `ravintio-plan`, or the orchestrator.

## Deferred

- Nothing deferred.
