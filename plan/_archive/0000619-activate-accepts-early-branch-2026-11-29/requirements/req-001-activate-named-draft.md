---
title: "Requirement: REQ-001 - Activate from a named draft"
summary: "The activate script takes a draft path when the early initiative branch holds no draft."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Activate from a named draft

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I activate an early initiative branch with no draft, so that the chart lands in one activation PR.

## Functional Requirements
- If `origin` holds `initiative/{id}-{slug}` and the branch holds no draft, the script uses the draft at the path the human names.
- The script reads the named draft before it switches branch.
- The script runs `git rm` for the draft folder only when the branch tracks it.
- If the human names no draft, the block message shows the draft-path form.
- The script refuses a named path outside the repo root, a symlink, and a draft whose status is not `charted`.

## Acceptance Criteria
- [ ] AC-1: early branch activates from a named draft
  - Given `origin` holds `initiative/{id}-{slug}` with one merged backlog chore commit and no draft
  - And a charted draft sits at `plan/roadmap/{id}-{slug}/initiative.md` in the working tree, untracked
  - When the human runs `initiative-activate.mjs --yes plan/roadmap/{id}-{slug}`
  - Then the script opens one PR into the branch with `plan/current-initiative/initiative.md` set to `active`
  - And the output holds no `holds no draft` text
- [ ] AC-2: no named draft still blocks
  - Given the same early branch and no path argument
  - When the human runs `initiative-activate.mjs --yes`
  - Then the script exits 1 with a `Blocked:` line that names the draft-path form
  - And it opens no PR
- [ ] AC-3: unsafe path refused
  - Given a named path that sits outside the repo root or is a symlink
  - When the human runs the script with that path
  - Then the script exits 1 with a `Blocked:` line before any branch change

## Dependencies
- None
