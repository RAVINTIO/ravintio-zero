---
title: "Discovery - 0000637-empty-input-criterion"
summary: "Raw discovery-pass findings for step 24 of initiative 0000613."
---
# Discovery - 0000637-empty-input-criterion

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000637-empty-input-criterion`, cut by the driver from the initiative branch, no commits yet |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.171.0`
- Prior features (`plan/_archive/`): latest are 0000631, 0000632, and 0000633, all 2026-11-29
- Constraining ADRs: none read for this change
- Component and data-ownership map: the pack source lives in `src/ravintio-zero/` and mirrors to `ravintio-zero/`

## Step inputs

- Backlog entry: 0000602, "Empty-input prompt in the requirement template"
- Chart row: step 24, bump `minor`, lane `template`, no `After`
- Queue items for step 24: none
- Decisions rows: the pack-edit row applies. The setup, rework, `ready`, pin, docs-unit, suite-limit, and `mktemp` rows apply when they arise.
- Hard-block note: the baseline run could not start before `design.md`, because `gate-write` blocks a write to `.t/` while no design exists.
