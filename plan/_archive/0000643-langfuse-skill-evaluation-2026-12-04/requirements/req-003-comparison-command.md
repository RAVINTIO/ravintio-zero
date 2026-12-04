---
title: "Requirement: REQ-003 - Comparison command"
summary: "eval-compare.mjs prints two result sets side by side."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Comparison command

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I compare two runs on the same briefs, so that I see each rubric score for both. For two models, I also see the cost per brief.

## Functional Requirements
- `node ravintio-zero/scripts/eval-compare.mjs {folder-a} {folder-b}` reads `results.json` in each folder.
- The command prints a heading line for each side with the skill, the skill commit, and the model.
- The command prints one table row for each brief and each rubric item. The columns are the brief, the item, the value in A, and the value in B.
- The `cost_usd` row appears for each brief in every comparison. It shows `none` where a side has no cost.
- A brief that only one side holds shows `missing` for the other side.
- The command needs no Langfuse server and no key.
- The command exits 2 with one line if a folder holds no readable `results.json`, or if the arguments are not two folders.

## Acceptance Criteria
- [ ] AC-1: two skill commits side by side
  - Given two result folders with the same model and different skill commits
  - When the command runs
  - Then it prints each commit in a heading
  - And each brief has a row for every rubric item with both values
- [ ] AC-2: two models with cost
  - Given two result folders with different models and a cost on each brief
  - When the command runs
  - Then each brief has a `cost_usd` row with both costs
- [ ] AC-3: a missing side or file
  - Given a brief that only folder A holds, and a second run with an unreadable `results.json`
  - When the command runs
  - Then the first shows `missing` under B
  - And the second exits 2 with one line

## Dependencies
- The `results.json` shape from REQ-002.
