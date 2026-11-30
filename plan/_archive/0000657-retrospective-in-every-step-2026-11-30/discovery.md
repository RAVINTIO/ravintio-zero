---
title: "Discovery - 0000657-retrospective-in-every-step"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000657-retrospective-in-every-step

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000657-retrospective-in-every-step`, cut by the driver, one commit (queue item entry) |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.176.0`. The merge queue sets the next version, a minor bump.
- Prior features (`plan/_archive/`): latest is 0000653-rule-7-done-field-order (2026-11-30), step 33 of this initiative.
- Constraining ADRs: ADR-0304 (ready file helper and recovery). No later ADR replaces it.
- Component map: one component, `ravintio-zero`. Pack files live in `src/ravintio-zero/` and mirror to `ravintio-zero/`.

## Step input

- Initiative 0000613 step 35, entry 0000651, bump minor, lane `ship`, after step 23 (merged).
- Queue item `ready-reply-needs-ready-file` adds entry 0000686 to this step. Both entries edit the ship skill and I-D Advance.
- Decisions rows naming step 35: none.
- Rule `rm-ship-retro` in `ravintio-zero/skills/ravintio-ship/SKILL.md` lets ship write `Retrospective: none`.
- `ravintio-zero/scripts/initiative-ready.mjs` writes `ready` through a temporary file and prints `I-D Advance: Ready:`. It does not read the file back before it prints.
- `--check` in the same script already reads and validates `ready`.
- Run-mode retrospective records use the name `{feature-id}-{date}.md` in `plan/retrospectives/`.
- Repo instructions (`ravintio-overrides/instructions/`): four custom files, none change this step.
- Baseline: the clean-clone suite started 2026-11-30T02:05:40Z.
