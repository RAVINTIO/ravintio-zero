---
title: "Risk Register - Skill line cap leaves headroom"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Skill line cap leaves headroom

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Version:** 0.212.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite reads a moved block from `SKILL.md` by file path, so it fails after the move. | medium | low | Run every suite that names the three skills. Update each pin and log a `Pin update:` line. | open |
| R-002 | technical | A moved anchor appears twice or not at all, so `rule_text` fails. | low | medium | The REQ-001 and REQ-002 tests resolve each moved anchor exactly once. | open |
| R-003 | operational | A parallel step edits the same skill and conflicts with the move. | low | low | The chart lane `cap` runs this step first. | open |
| R-004 | technical | The installed copy under `.claude/skills/` drifts from the source. | low | low | Run `sync-installed.mjs` and its `--check` before the commit. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A reader follows a pointer line to a reference file before the topic. | A rule gets missed. The Pack Index names each topic to prevent it. | open |
| A-002 | The 1600-line headroom line leaves room for the 28 later steps. | Later steps hit the cap again and free more lines. | open |
