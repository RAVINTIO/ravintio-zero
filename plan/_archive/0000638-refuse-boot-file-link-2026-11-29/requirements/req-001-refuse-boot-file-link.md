---
title: "Requirement: REQ-001 - Refuse a link at the boot file path"
summary: "Setup writes nothing through a link at the boot file path."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Refuse a link at the boot file path

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Source:** US-001
**Priority:** must-have

## User Story

As a developer, I run setup on a repo with a link at a boot file path, so that setup writes nothing through it.

## Functional Requirements
- `setup.sh` and `setup.ps1` check the boot file path (`CLAUDE.md` for claude-code, `AGENTS.md` for codex) before the regenerate write.
- If the path is a link, valid or broken, setup prints `  ! Refused: {file} is a link, boot file not written`, skips the regenerate write, and skips the override append.
- Setup exits 0 after a refusal and carries on with the rest of the install.
- A link at `AGENTS.md` under codex still prints the existing writing block refusal line.
- A plain boot file, a missing one, and an empty one install as before.

## Acceptance Criteria
- [ ] AC-1: link refused
  - Given a repo whose boot file path is a link to a file outside the pack
  - When setup runs for the tool that owns that boot file
  - Then setup exits 0, prints the fixed line, and leaves the link target with its bytes
- [ ] AC-2: broken link and overrides
  - Given a broken link at the boot file path and an override file in `ravintio-overrides/instructions/`
  - When setup runs
  - Then setup creates no link target and the link stays
- [ ] AC-3: plain file unchanged
  - Given a plain boot file or none
  - When setup runs
  - Then setup prints no refusal line and the boot file holds the template text

## Dependencies
- Entry 0000551 supplies the Codex writing block refusal line. This requirement keeps it.
