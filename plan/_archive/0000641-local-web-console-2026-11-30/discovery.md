---
title: "Discovery - 0000641-local-web-console"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000641-local-web-console

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `docs/about.md` holds version 0.182.0 |
| Git pre-flight | Branch `feat/0000641-local-web-console` in worktree step-28, cut from the initiative branch by the driver. No human present. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.182.0`
- Prior features (`plan/_archive/`): latest are 0000655, 0000657, 0000659 (2026-11-30)
- Constraining ADRs: see `docs/adr/`
- Component map: `src/ravintio-zero` is the one component, mirrored to `ravintio-zero/`
- Backlog entry for this step: 0000605 (optional local web console)
- Repo instructions: four overrides in `ravintio-overrides/instructions/` (git permissions, subagent decomposition, ship push and PR, standing setup refresh)
