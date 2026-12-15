---
title: "Risk Register - Plan scan causes for anchors and living docs"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan scan causes for anchors and living docs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Version:** 0.216.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new sentence drops a key term that an `assert_rule` suite pins on one of the five edited bullets. | medium | low | Append text only. Run the 16 suites that read the file after each edit. | open |
| R-002 | technical | A sub-label adds a line break, so the scan passes 25 lines and `test-0000567` fails. | low | low | Keep each addition inside its bullet. Count lines with the suite's own command. | open |
| R-003 | technical | A new sentence has a banned word, so the pack wording tests fail. | low | low | Run `test-0000042-req-010-pack-wording-allowlist.sh` before the commit. | open |
| R-004 | technical | The two trees differ after the edit, so `test-0000567` fails on the tree match. | low | medium | Edit `src/ravintio-zero/` first and copy the file with `sync-installed.mjs`. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A bold sub-label inside an existing bullet adds no line to the scan. | The scan passes 25 lines and the cap suites fail. | open |
| A-002 | The suites named in the new text exist under those names. | A pin cites a missing file. | open |
