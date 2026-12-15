---
title: "Risk Register - Chart checks"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Chart checks

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000898-chart-checks
**Version:** 0.219.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new rule splits the text of an anchored rule above it, so an `assert_rule` suite loses a key term. | medium | low | Place each anchor after the last line of the rule above it. Run the suites that read the file. | open |
| R-002 | technical | A new sentence has a banned word, so the pack wording tests fail. | low | low | Run `test-0000042-req-010-pack-wording-allowlist.sh` before the commit. | open |
| R-003 | technical | The two trees differ after the edit, so `sync-installed.mjs --check` fails. | low | medium | Edit `src/ravintio-zero/` first and copy with `sync-installed.mjs`. | open |
| R-004 | operational | The living doc trace hash for `docs/how-zero-works.md` goes stale after the edit. | medium | low | Update the doc and the trace fixture in the docs unit. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Chart follows the standards text, so a new rule adds the check. | The checks never run. | open |
| A-002 | The four section headings keep their current names. | A rule lands in the wrong section. | open |
