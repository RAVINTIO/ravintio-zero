---
title: "Discovery - 0000619-activate-accepts-early-branch"
summary: "Raw discovery-pass findings for initiative 0000613 step 6."
---
# Discovery - 0000619-activate-accepts-early-branch

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | Source in `src/` beside `plan/_archive/` |
| Git pre-flight | Branch `feat/0000619-activate-accepts-early-branch`, initiative step worktree, cut by the driver |
| Skills inbox | empty (`ravintio-zero/skills-inbox/` holds no `SKILL.md`) |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.161.0`
- Prior features (`plan/_archive/`): latest are 0000627-plan-names-both-test-trees, 0000631-sentinel-own-call, 0000632-design-first-root-paths (all 2026-11-29)
- Constraining ADRs: none read yet, the plan phase checks them
- Component map: pack source in `src/ravintio-zero/`, installed mirror in `ravintio-zero/`
- Repo instructions: four files in `ravintio-overrides/instructions/` (local git only, subagent decomposition, ship push and PR, standing setup refresh approval)
- Backlog: entry 0000612 comes from the step 6 row of the initiative. Its Suggested Action lists four items. The observable condition covers the activate script only.
- Code read: `ravintio-zero/scripts/initiative-activate.mjs` blocks at the `holds no draft to activate` check when `origin` holds the branch and the branch has no `plan/roadmap/{id}-{slug}/initiative.md`.
- Tests read: `test-0000399-req-001-activate.sh` and `test-0000043-req-003-roadmap-activate.sh` cover the script and the draft path.
- Queue: `plan/.initiative-queue/` holds no item that names step 6.
- Decision rows: the chart lists nine rows for steps 1 to 30. None names step 6 alone.
