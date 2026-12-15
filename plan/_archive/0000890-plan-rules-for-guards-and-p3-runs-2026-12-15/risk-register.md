---
title: "Risk Register - Plan rules for guards and P3 runs"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan rules for guards and P3 runs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Version:** 0.223.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A new sentence has a banned word or runs long, so the pack wording tests or `prose-check.mjs` fail. | medium | low | Keep sentences short. Run `test-0000042-req-010-pack-wording-allowlist.sh` and `prose-check.mjs` before each commit. | open |
| R-002 | technical | The Pack Index row edit breaks `test-0000742` or `test-0000889`, which pin terms in that row. | low | low | Keep every existing term and add the new triggers after them. | open |
| R-003 | technical | The edit to `piv-cause-workflow-job` drops `ravintio.yml`, which `test-0000355` pins. | low | low | Keep the original grep sentence and add the new sentences after it. | open |
| R-004 | technical | The edit to `how-zero-works.md` changes a traced step hash, so `test-0000753` fails or the doc passes its 800-word limit. | medium | low | Record the trace with `process-trace.mjs record` in both trees. Keep the doc edit short. | open |
| R-005 | technical | The two trees differ after the edit, so `test-0000567` fails. | low | medium | Edit `src/ravintio-zero/` first and copy with `sync-installed.mjs`. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The Pack Index row can name the new triggers with no new line. | `SKILL.md` grows past its pinned 213 lines. | open |
| A-002 | No other rule uses the four new ids. | `assert_rule` finds two anchors. | open |
