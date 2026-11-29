---
title: "Discovery - 0000629-pin-update-marker"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000629-pin-update-marker

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000629-pin-update-marker`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.161.0`
- Prior features (`plan/_archive/`): 0000617 (build log check rejects out-of-order markers) and 0000580 (log a non-TDD unit with a class) edited the same check.
- Constraining ADRs (unless superseded): none found that bear on the check.
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the scripts, skills, standards and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000586, listed on the step 16 row.
- Edit targets: `build-log-check.mjs` (check 8), `workflow-governance-standards.md` (marker lines), `orchestrator-exception-stops.md` (postmortem rule), and the `build-log` template comment. Each lives under both trees.
- Check 8 counts every `Rework:` line as a stop that needs a `Postmortem:` line. `workflow-metrics.mjs` counts only `Rework: REQ-{nnn}:` lines, so a `Pin update:` line adds no rework loop.
- The chart row "A test pins text that the step edits" already names `Pin update:` after step 16 merges. The chart needs no edit.
- Chart widening for step 16: approved by the human on 2026-11-28 in `## Decisions`.
- Decision rows for step 16: 9 rows from `decision-rows.mjs list --step 16`.
- Queue items for step 16: none.
- Strict mode: `plan/.orchestrator-strict` exists.
