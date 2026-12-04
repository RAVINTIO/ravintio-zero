---
title: "Discovery - 0000624-setup-ignores-initiative-ack"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000624-setup-ignores-initiative-ack

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000624-setup-ignores-initiative-ack`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.158.0`
- Prior features (`plan/_archive/`): 0000621, 0000626, 0000631 from this initiative. Feature 0000357 added `plan/.prefix-misses.log` to both ignore files and is the closest precedent.
- Constraining ADRs (unless superseded): none read for this change
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns `setup.sh`, `setup.ps1`, the pack `.gitignore`, and the tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000604, listed on the step 11 row.
- Gap: the pack `ravintio-zero/.gitignore` has no `plan/.initiative-ack` line. The repo root `.gitignore` has it at line 34.
- Gap: `setup.sh` (`initialize_repo`) and `setup.ps1` (`Initialize-RavintioRepo`) copy the pack `.gitignore` only when the consumer has no root `.gitignore`. Otherwise they print `skipped` and add nothing.
- Precedent: `test-0000357-req-004-prefix-misses-ignored.sh` checks both ignore files and a fresh repo.
- Decision rows for step 11: 9 rows from `decision-rows.mjs list --step 11`. None change the work. The pack edit row requires the `src/ravintio-zero/` and `ravintio-zero/` mirror.
- Queue items for step 11: none.
- Strict mode: `plan/.orchestrator-strict` exists.
