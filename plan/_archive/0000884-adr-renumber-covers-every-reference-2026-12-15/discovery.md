---
title: "Discovery - 0000884-adr-renumber-covers-every-reference"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000884-adr-renumber-covers-every-reference

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. Assumed without asking. |
| Git pre-flight | `feat/0000884-adr-renumber-covers-every-reference`, cut by the initiative driver from the initiative branch. The human confirmation is not asked in a step session. |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.219.0`
- Prior features (`plan/_archive/`): 0000877, 0000880, 0000883, 0000885, 0000887, 0000889, 0000894, 0000898 and earlier runs.
- Constraining ADRs (unless superseded): ADR 0312 (id collision renumber). The next free ADR number is 0408.
- Component / data-ownership map (`docs/`): the pack component `src/ravintio-zero/` owns `scripts/id-collisions.mjs`. `ravintio-zero/` is the installed copy of the same files.

## Findings for this step

- Step 8 of initiative 0000876 lists three entries: 0000836, 0000800, and 0000810. All three concern `renumberCollisions` in `ravintio-zero/scripts/id-collisions.mjs`.
- Entry 0000836 is already built. The title pattern accepts leading zeros and keeps the padding. `test-0000623-req-001-seven-digit-adr.sh` pins it. The fix is commit 2869ec27.
- Entry 0000810 has two parts left. Commit 92c7b643 built the command line, the printed line for each renumber, and exit 1 on a failed renumber. The parts left are to skip a hand-renamed ADR and to name an unfixable collision.
- Entry 0000800 is open. The renumber rewrites `ADR-{id}` and not `ADR {id}`, and it prints no warning for an added line that still holds an old id.
- The agent filed the queue item `backlog-coordinator-id-clashes-with-step-branch-ids` as backlog entry 0000919 in commit 8bcf0c44.
- `ravintio-zero/` and `src/ravintio-zero/` hold identical files at the base commit.
- Chart `## Decisions` rows that apply: the rows for steps 1-29.
