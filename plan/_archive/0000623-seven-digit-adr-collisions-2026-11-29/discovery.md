---
title: "Discovery - 0000623-seven-digit-adr-collisions"
summary: "Raw discovery-pass findings for initiative 0000613 step 10."
---
# Discovery - 0000623-seven-digit-adr-collisions

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | Source in `src/` beside `plan/_archive/` |
| Git pre-flight | Branch `feat/0000623-seven-digit-adr-collisions`, initiative step worktree, cut by the driver |
| Skills inbox | empty (no `ravintio-zero/skills-inbox/`) |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.167.0`
- Prior features (`plan/_archive/`): latest are 0000622, 0000629, 0000631, and 0000632 (all 2026-11-29)
- Component map: pack source in `src/ravintio-zero/`, installed mirror in `ravintio-zero/`
- Repo instructions: four files in `ravintio-overrides/instructions/` (local git only, subagent decomposition, ship push and PR, standing setup refresh approval)
- Backlog: 0000600 comes from the step row. The queue holds no item for step 10.
- Code read:
  - `ravintio-zero/scripts/id-collisions.mjs` matches ADR files with `^docs/adr/(\d{4})-`.
  - The module takes the new id width from `docs/adr/.next-id`, and defaults to 4 digits when the file is absent.
  - The title rewrite matches `title: "ADR {n}:` with leading zeros stripped.
  - The existing test is `ravintio-zero/tests/test-0000485-req-001-id-collisions.sh`. It covers four-digit ADRs only.
- Stale backlog review: the step takes one entry and leaves the rest for their own steps.
