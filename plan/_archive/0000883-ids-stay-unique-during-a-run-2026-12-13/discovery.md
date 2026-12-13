---
title: "Discovery - 0000883-ids-stay-unique-during-a-run"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000883-ids-stay-unique-during-a-run

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000883-ids-stay-unique-during-a-run`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.212.0`
- Prior features (`plan/_archive/`): the latest is 0000877 (skill line cap leaves headroom), then 0000842 and 0000840.
- Constraining ADRs: ADR-0383 (reserve above the initiative counter), ADR-0385 (uncommitted entry detection), and ADR-0312 (id collisions at the base merge).
- Component / data-ownership map: one component, `ravintio-zero`, with the source in `src/ravintio-zero/` mirrored to `ravintio-zero/`.

## Step findings

- Entries: 0000867, 0000811, 0000775, 0000777. None has a fix yet. `reserve-id.mjs` reads the initiative counter only from a chart in its own tree. `ravintio-file-backlog` checks the slug in the target `plan/backlog/` only.
- Scripts in scope: `reserve-id.mjs`, `backlog-uncommitted.mjs`, `id-collisions.mjs`, `pipeline-wait.mjs`, `initiative-activate.mjs`, and `initiative-queue.mjs`. Each has a copy in `src/ravintio-zero/scripts/`.
- Skill lines: skills total 1631 of the 1720 cap, which leaves 89 lines.
- Decisions rows for step 7: the 16 general rows. No row names this step alone.
- Guard check: no entry widens a guard. Each fix makes a script refuse more input.
