---
title: "Discovery - 0000890-plan-rules-for-guards-and-p3-runs"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000890-plan-rules-for-guards-and-p3-runs

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `source in src/ beside plan/_archive/` |
| Git pre-flight | `branch feat/0000890-plan-rules-for-guards-and-p3-runs, cut by the initiative driver from the initiative branch, tree clean` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.222.0`
- Prior features (`plan/_archive/`): 255 archived runs. The latest are 0000898-chart-checks and 0000894-docs-pass-and-validate-order, both 2026-12-15.
- Constraining ADRs (unless superseded): none read for this step. P1 reads the ADR index.
- Component / data-ownership map (`docs/`): one component, `src/ravintio-zero/`, mirrored to `ravintio-zero/`.
- Repo instructions (`ravintio-overrides/instructions/`): custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship push and raise PR, custom-006 standing setup refresh approval.
- Initiative: 0000876, step 14 of 29, bump `minor`, no `Decisions` row names step 14 alone. The rows for steps 1-29 apply.
- Backlog entries in scope: 0000796, 0000805, 0000809, 0000816, 0000821. None is already done.
- Skill line headroom: 1569 of 1720 lines, 151 free. The edits go to `references/` files, so the step adds no skill lines.
- Queue: `plan/.initiative-queue/` does not exist.
