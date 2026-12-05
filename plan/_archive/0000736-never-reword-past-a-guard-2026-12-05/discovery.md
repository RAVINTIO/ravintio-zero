---
title: "Discovery - 0000736-never-reword-past-a-guard"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000736-never-reword-past-a-guard

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | The driver cut `feat/0000736-never-reword-past-a-guard` from `019a7576`, the initiative tip |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.189.0`
- Prior features (`plan/_archive/`): the latest steps of initiative 0000613, including 0000640 (the run that split a word past `merge-guard`), 0000657, 0000659, and 0000661
- Constraining ADRs (unless superseded): none found for the rule this step adds
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`, with source in `src/ravintio-zero/` and a mirror in `ravintio-zero/`
- Size caps: the orchestrator `SKILL.md` holds 8937 of 9000 bytes. All skill files hold 1714 of 1720 lines.
- `hook-enforcement.md` names no route for a step after a block.
- Repo instructions: four files in `ravintio-overrides/instructions/`
