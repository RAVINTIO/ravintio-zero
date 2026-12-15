---
title: "Risk Register - ADR renumber covers every reference"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - ADR renumber covers every reference

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Version:** 0.219.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The `ADR {id}` rewrite changes a line that cites a different number. | low | medium | The rewrite stays on Markdown lines that the PR added, and a suite pins a line that must stay. | open |
| R-002 | technical | The queue stops on an unresolved collision that a step could ignore. | low | medium | A suite pins the stop reason. The reason names the collision so the step fixes it by hand. | open |
| R-003 | technical | A skip hides a collision that a step has not fixed. | low | high | The skip needs the PR file absent from the index. A suite pins a world where the file is present and still collides. | open |
| R-004 | technical | The two trees differ after the edit, so `sync-installed.mjs --check` fails. | low | medium | Edit `src/ravintio-zero/` first and copy with `sync-installed.mjs`. | open |
| R-005 | operational | The living doc trace for `docs/how-zero-works.md` goes stale after the standards edit. | medium | low | Update the doc and the trace fixture in the docs unit. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A hand-renamed ADR leaves the PR file absent from the index. | The skip never triggers and the command still fails. | open |
| A-002 | Callers ignore extra properties on the returned array. | A caller breaks. | open |
