---
title: "Discovery - 0000887-plan-scan-causes-for-anchors-and-living-docs"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000887-plan-scan-causes-for-anchors-and-living-docs

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. Assumed without asking. |
| Git pre-flight | `feat/0000887-plan-scan-causes-for-anchors-and-living-docs`, cut by the initiative driver from the initiative branch. The human confirmation is not asked in a step session. |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.215.0`
- Prior features (`plan/_archive/`): 0000880, 0000883, 0000885 and earlier runs of initiative 0000876. Steps 1, 4, 7, and 9 merged.
- Constraining ADRs (unless superseded): none read for this change.
- Component / data-ownership map (`docs/`): the pack component `src/ravintio-zero/` owns the plan skill and its references. `ravintio-zero/` is the installed copy of the same files.

## Findings for this step

- Step 11 of initiative 0000876 builds six backlog entries: 0000757, 0000762, 0000768, 0000783, 0000784, 0000849. All six edit `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` and its copy under `src/ravintio-zero/`.
- The scan holds exactly 25 lines. The 25 counts the non-blank lines of the SKILL.md scan section and of the reference file. Suites `test-0000383`, `test-0000567`, `test-0000741`, and others cap it at 25.
- Entry 0000784 says its new cause needs a higher cap. The chart decision for entries that widen a check says to take the option that widens nothing. The design folds each new cause into an existing anchored bullet and leaves the cap at 25.
- Pinning suites for the file: `test-0000383`, `test-0000562`, `test-0000567`, `test-0000568`, `test-0000569`, `test-0000570`, `test-0000571`, `test-0000577`, `test-0000620`, `test-0000627`, `test-0000628`, `test-0000741`, `test-0000246`.
- `test-0000567` requires both trees to match for the reference file.
- No queue item names step 11.
- Chart `## Decisions` rows that apply: all rows for steps 1-29. The list prints one line for each row that names step 11.
