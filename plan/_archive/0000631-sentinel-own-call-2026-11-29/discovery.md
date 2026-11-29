---
title: "Discovery - 0000631-sentinel-own-call"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000631-sentinel-own-call

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000631-sentinel-own-call`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.155.0`
- Prior features (`plan/_archive/`): 0000614, 0000617, 0000626 from this initiative. Step 13 (0000626) edited step 4 of the same file and is the closest precedent.
- Constraining ADRs (unless superseded): none read for this text change
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the skill files and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000587, listed on the step 18 row.
- Entry correction: the entry names "step 4" of Discovery Start Actions. The sentinel is step 6 (`p0-start-sentinel`) in `orchestrator-p0-start-actions.md`.
- Edit target: `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` and its copy under `src/ravintio-zero/`.
- Pins: `test-0000559-req-001-baseline-first.sh` and `test-0000023-req-002-marker-commit-lifecycle.sh` read the `p0-start-sentinel` rule.
- Decision rows for step 18: 8 rows from `decision-rows.mjs list --step 18`. None change the work.
- Queue items for step 18: none.
- Strict mode: `plan/.orchestrator-strict` exists. The auto-mode classifier refused the write of `plan/.orchestrator-ack`, so no ack file exists.
