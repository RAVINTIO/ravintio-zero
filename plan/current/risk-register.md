---
title: "Risk Register - Prose check friction"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Prose check friction

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Version:** 0.224.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The shared passive pattern finds new breaches in files that the prose baseline covers | medium | medium | Measure the repo before the commit. If a count rises, narrow the pattern or rewrite the sentence. Run `prose-check.mjs check` and `diff`. | open |
| R-002 | technical | The shared sentence splitter changes the docs check counts for an existing doc | medium | medium | Run `docs-check.mjs` over every doc and compare with the base. Rewrite the sentence if a doc fails. | open |
| R-003 | technical | An edit to a frozen orchestrator reference line fails the split suite | medium | low | Add new lines and leave the base lines alone. Run `test-0000151-req-011`. | open |
| R-004 | operational | `gate-write` fails to load `docs-rules.mjs` because it now imports `prose-rules.mjs` | low | high | Both files install in one folder. A suite loads both from the installed copy. | open |
| R-005 | technical | An added sentence breaks a size cap or the skill line cap | low | low | Free lines are 84 of 1720. Run the cap suites. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both hook modules install together in `hooks/enforcement/` | `gate-write` fails to start | open |
| A-002 | The union of both passive patterns adds few breaches | A baseline count rises and the step rewrites text | open |
