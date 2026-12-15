---
title: "Risk Register - Plan scan causes for doc readers and pins"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan scan causes for doc readers and pins

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Version:** 0.222.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A longer bullet in `test-impact-causes.md` breaks a pinned term in `test-0000383`, `test-0000562`, `test-0000567`, or `test-0000887`. | low | low | The edit appends text and keeps each pinned term. P2 runs the four suites. | open |
| R-002 | technical | The edited P3 step breaks `test-0000383` or `test-0000634`. | low | low | The edit appends one sentence. P2 runs both suites. | open |
| R-003 | technical | A new sentence fails a pack wording test. | medium | low | Keep each sentence under 25 words and run `prose-check.mjs`. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both new causes fit as added sentences in existing bullets, with no new line. | The scan passes 25 lines and four suites fail. | open |
| A-002 | The P3 step takes one more sentence with no new line. | The skill line cap total rises past 1569. | open |
