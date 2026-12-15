---
title: "Risk Register - Guard advice and hook false positives"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Guard advice and hook false positives

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Version:** 0.221.0
**Overall Risk Level:** medium

> Every entry must be specific to this feature. Do not produce generic risks.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | The quote skip lets a real forced add pass inside a `gh` call. | low | high | The skip needs `gh pr` or `gh issue` as the first words. It keeps any quote that holds `$(` or a backtick. REQ-006 to REQ-009 hold one criterion per bypass form. | open |
| R-002 | security | The scratch helper becomes a way to add files to the real repo. | low | high | The helper takes only a new or empty folder under an allowed root. It never passes a force flag. REQ-002 tests each refusal. | open |
| R-003 | technical | A suite pins the old `rm-shell-guards` text or start action text. | medium | low | The scan lists each pin. The step updates it and logs a `Pin update:` line. | open |
| R-004 | technical | A quoted title that holds `;` or `&&` still splits into segments and blocks. | low | low | The step documents the limit in the hook header. The false positive stays as strict as today. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Reference and standards files take the new text with no skill line growth. | The step frees lines in the same skill first. | open |
| A-002 | A `gh pr` or `gh issue` call runs no `git` through a quoted argument that holds no substitution. | A suite catches the form, and the step removes the skip for it. | open |
