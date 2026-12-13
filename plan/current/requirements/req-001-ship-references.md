---
title: "Requirement: REQ-001 - Ship rule text lives in a reference file"
summary: "Five blocks of the ship skill move to references/ship-steps.md with every rule anchor kept."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Ship rule text lives in a reference file

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I move rule text into `references/` files, so that the skills fit well under the cap. (0000787)

## Functional Requirements
- `ravintio-ship/references/ship-steps.md` holds the changelog template, the build assessment, the PR step, the PRs into main rules, and the initiative step rules.
- The text of each moved block stays word for word, and each rule anchor stays.
- `ravintio-ship/SKILL.md` holds a Pack Index table that names each moved topic, and one line under each step heading that points to it.
- `ravintio-ship/SKILL.md` holds at most 135 lines.

## Acceptance Criteria
- [ ] AC-1: Each moved anchor resolves once
  - Given the anchors `shp-changelog`, `shp-assessment-input`, `shp-pr-title-body`, `shp-main-single-commit`, and `rm-ship-initiative-ready`
  - When `rule_text` scans the pack
  - Then each anchor resolves in `references/ship-steps.md` and no anchor reports a duplicate
- [ ] AC-2: The skill points to the reference
  - Given `ravintio-ship/SKILL.md`
  - When a test reads the Pack Index
  - Then it names `references/ship-steps.md` and holds at most 135 lines
- [ ] AC-3: Every ship anchor survives
  - Given the anchor list of the ship skill at the base commit
  - When a test scans `skills/ravintio-ship/`
  - Then each anchor resolves exactly once

## Dependencies
- None.
