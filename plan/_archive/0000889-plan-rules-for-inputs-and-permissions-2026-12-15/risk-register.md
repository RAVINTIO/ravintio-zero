---
title: "Risk Register - Plan rules for inputs and permissions"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan rules for inputs and permissions

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Version:** 0.217.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new sentence has a banned word or runs long, so the pack wording tests or `prose-check.mjs` fail. | medium | low | Keep sentences short. Run `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs` before each commit. | open |
| R-002 | technical | The Pack Index row change breaks `test-0000742-req-001-003-plan-rules.sh`, which pins three terms in that row. | low | low | Keep the existing three terms in the row and add the new triggers after them. | open |
| R-003 | technical | The two trees differ after the edit, so `test-0000567` fails on the tree match. | low | medium | Edit `src/ravintio-zero/` first and copy with `sync-installed.mjs`. | open |
| R-004 | technical | The edit to `how-zero-works.md` changes a traced step hash, so `test-0000753` fails or the doc passes its 800-word limit. | medium | low | Record the trace with `process-trace.mjs record` in both trees. Keep the edit to a few words. Run `docs-check.mjs check`. | open |
| R-005 | technical | The plan `SKILL.md` grows and breaks the skill line cap or its pinned size. | low | medium | Reword the existing row and add no line. Count with `cat ravintio-zero/skills/*/SKILL.md \| wc -l`. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The Pack Index row can name six more triggers with no new line. | `SKILL.md` grows past its pinned size. | open |
| A-002 | No other rule uses the six new ids. | `assert_rule` finds two anchors. | open |
