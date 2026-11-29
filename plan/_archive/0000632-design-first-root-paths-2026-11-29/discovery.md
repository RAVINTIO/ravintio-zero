---
title: "Discovery - 0000632-design-first-root-paths"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000632-design-first-root-paths

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000632-design-first-root-paths`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.158.0`
- Prior features (`plan/_archive/`): 0000631 (step 18) added a sentence to step 6 of the same file and is the closest precedent.
- Constraining ADRs (unless superseded): ADR-0357 (sentinel gets its own call)
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the skill files and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000588, listed on the step 19 row.
- Edit target: `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` and its copy under `src/ravintio-zero/`.
- Hook behaviour: `gate-write.mjs` blocks a write outside `plan/` and `docs/` when `plan/current/design.md` is missing. It resolves a path against the call's folder, so a bare name after `cd plan/current` falls outside the design's component paths.
- Pins: `test-0000559-req-001-baseline-first.sh` and `test-0000023-req-002-marker-commit-lifecycle.sh` read start-action rules. Step 18 touched them at the sentinel rule.
- Decision rows for step 19: 8 rows from `decision-rows.mjs list --step 19`. None change the work.
- Queue items for step 19: none (`plan/.initiative-queue/` does not exist).
- Strict mode: `plan/.orchestrator-strict` exists. Step 18 found the classifier refused the ack write.
