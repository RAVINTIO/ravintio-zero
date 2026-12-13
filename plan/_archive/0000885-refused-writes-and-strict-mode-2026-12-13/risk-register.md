---
title: "Risk Register - Refused writes and strict mode"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Refused writes and strict mode

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000885-refused-writes-and-strict-mode
**Version:** 0.213.0
**Overall Risk Level:** low

> Every entry must be specific to this feature. Do not produce generic risks.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite pins the old strict banner text, so the new text fails it. | medium | low | The test impact scan lists each pin. The step updates it and logs a `Pin update:` line. | open |
| R-002 | security | The banner change adds a quiet path by mistake, such as an early exit. | low | high | REQ-005 holds one criterion per bypass form. Each criterion checks that the banner still prints. | open |
| R-003 | operational | Prompt text in the dispatch skeleton breaks a suite that pins the template. | low | low | The scan found no pin on the prompt text. The step runs the dispatch suites. | open |
| R-004 | technical | The banner prints an ack value, which could inject text into the session. | low | medium | The banner prints fixed text for the cause and never the file content. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Reference and standards files take the new rule text with no skill line growth. | The step frees lines in the same skill first. | open |
| A-002 | The strict hook exits 0 in every path, so a text change blocks nothing. | A suite fails and the step restores the exit path. | open |
