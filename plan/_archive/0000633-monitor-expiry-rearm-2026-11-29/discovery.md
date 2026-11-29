---
title: "Discovery - 0000633-monitor-expiry-rearm"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000633-monitor-expiry-rearm

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000633-monitor-expiry-rearm`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.161.0`
- Prior features (`plan/_archive/`): 0000626 (step 13) edited the same baseline rule to add the 7200000 timeout. 0000557 added the end marker wait that this step extends.
- Constraining ADRs (unless superseded): ADR-0357 (sentinel gets its own call)
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the skill files and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000591, listed on the step 20 row.
- Problem: a Monitor expires after 10 minutes with no event, also in persistent mode. A 30-minute suite needs three or more re-arms, and each costs a turn.
- Edit targets: rule `p0-start-baseline` in `orchestrator-p0-start-actions.md` and rule `orc-p3-fast-suite-wait` in `ravintio-validate-and-accept/SKILL.md`, in both skill trees.
- Pins: `test-0000557-req-001-safe-suite-wait.sh` and `test-0000626-req-001-baseline-timeout.sh` read both rules. They need `end marker`, `process id`, `pgrep -f`, `background`, `timeout`, and `7200000` to stay.
- Decision rows for step 20: 8 rows from `decision-rows.mjs list --step 20`. None change the work.
- Queue items for step 20: none (`plan/.initiative-queue/` does not exist).
- Strict mode: `plan/.orchestrator-strict` exists. The ack file holds the session id.
