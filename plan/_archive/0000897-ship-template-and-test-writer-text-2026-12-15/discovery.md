---
title: "Discovery - 0000897-ship-template-and-test-writer-text"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000897-ship-template-and-test-writer-text

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior features |
| Git pre-flight | branch `feat/0000897-ship-template-and-test-writer-text`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.225.0`
- Prior features (`plan/_archive/`): the latest merged step is 0000896-prose-check-friction, on 2026-12-15
- Constraining ADRs (unless superseded): none found that names the six changes
- Component / data-ownership map: one component, `ravintio-zero`, with its source in `src/ravintio-zero/` and an installed copy in `ravintio-zero/`
- Skill text: the `SKILL.md` files hold 1575 lines, under the cap of 1720
- Already done: the literal-path part of backlog entry 0000852 landed in commit `121914c1` (0000842, #335)
