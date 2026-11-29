---
title: "Discovery - 0000628-scan-cause-renumbered-list"
summary: "Raw discovery-pass findings for initiative 0000613 step 15."
---
# Discovery - 0000628-scan-cause-renumbered-list

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | Source in `src/` beside `plan/_archive/` |
| Git pre-flight | Branch `feat/0000628-scan-cause-renumbered-list`, initiative step worktree, cut by the driver |
| Skills inbox | empty (no `ravintio-zero/skills-inbox/`) |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.162.0`
- Prior features: step 14 (0000627) merged and edits the same file
- Constraining ADRs: none read yet, the plan phase checks them
- Component map: pack source in `src/ravintio-zero/`, installed mirror in `ravintio-zero/`
- Repo instructions: four files in `ravintio-overrides/instructions/`
- Backlog: 0000594 asks for a `Renumbered list` cause in the scan. Step 15 builds it.
- Scan size: the scan holds 22 lines and nine suites cap it at 22. A new cause needs one line freed, so the step merges the SKILL.md pointer line into the scan paragraph.
