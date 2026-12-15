---
title: "Discovery - 0000889-plan-rules-for-inputs-and-permissions"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000889-plan-rules-for-inputs-and-permissions

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. Assumed without asking. |
| Git pre-flight | `feat/0000889-plan-rules-for-inputs-and-permissions`, cut by the initiative driver from the initiative branch. The human confirmation is not asked in a step session. |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.216.0`
- Prior features (`plan/_archive/`): 0000880, 0000883, 0000885, 0000887 and earlier runs of initiative 0000876. Steps 1, 4, 7, 9, and 11 merged.
- Constraining ADRs (unless superseded): none read for this change.
- Component / data-ownership map (`docs/`): the pack component `src/ravintio-zero/` owns the plan skill and its references. `ravintio-zero/` is the installed copy of the same files.

## Findings for this step

- Step 13 of initiative 0000876 builds six backlog entries: 0000755, 0000765, 0000770, 0000782, 0000774, 0000786. All six add a rule to the `ravintio-plan` skill.
- `ravintio-zero/skills/ravintio-plan/SKILL.md` holds 213 lines. All skill files total 1564 of the 1720-line cap, so 156 lines are free. The `SKILL.md` scan section holds 25 lines and a cap suite pins it.
- `references/plan-rules.md` holds 25 lines. Its Pack Index row in `SKILL.md` names the topics that trigger a read. The six rules go in this reference file, which keeps `SKILL.md` near its current size.
- Entry 0000770 says entry 0000701 covers the same idea for guard changes. The rule `plan-guard-bypass-list` already covers guards. The new rule covers a unit that contains another process.
- Entry 0000786 says the P2 pre-flight rule now catches the failure before CI. The plan rule still has no text for a Test impact row that needs an edit.
- No entry has a fix in the tree. A grep of the plan skill, the execution plan template, and the requirement template for `update_when`, `reset`, `captured sample`, and `sandbox` found none.
- Pinning suite for the reference file: `test-0000742-req-001-003-plan-rules.sh`. `test-0000877-req-004-plan-free-lines.sh` pins the free-lines rule in the same file. `test-0000567` requires both trees to match.
- No queue item names step 13.
- Chart `## Decisions` rows that apply: the rows for steps 1-29.
