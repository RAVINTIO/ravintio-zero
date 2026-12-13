---
title: "Risk Register - Ids stay unique during a run"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Ids stay unique during a run

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Version:** 0.213.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A change to `id-collisions.mjs` alters the merge queue renumber. | low | medium | The suites 0000485 and 0000748 run in P3. The change only narrows what the script rewrites. | open |
| R-002 | technical | A reservation skips ids when a sibling counter is far ahead. | low | low | The script ignores a sibling value that does not fit the local width. | open |
| R-003 | security | A sibling worktree counter is a symlink to a large file. | low | low | The script requires a regular file of at most 64 bytes. | open |
| R-004 | operational | The slug check blocks a legitimate entry with a repeated slug. | low | low | The refusal names the entry, so the human picks a new slug or reads the old entry. | open |
| R-005 | technical | A suite pins text of a script that this step edits. | medium | low | The step updates each pin and logs it. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `git worktree list --porcelain` works on every supported Git version. | The sibling read finds none and keeps the local counter. | open |
| A-002 | Markdown files hold every PR line that needs the renumber. | A renumber misses a reference in another file type. | open |
