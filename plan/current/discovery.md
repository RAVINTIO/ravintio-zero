---
title: "Discovery - 0000891-build-log-mark-script-and-template"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000891-build-log-mark-script-and-template

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `source in src/ beside plan/_archive/` |
| Git pre-flight | `feat/0000891-build-log-mark-script-and-template, cut from the initiative branch by the driver. No human confirmation in a step session.` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.212.0`
- Prior features (`plan/_archive/`): latest is 0000877-skill-line-cap-leaves-headroom (2026-12-13), step 1 of this initiative.
- Constraining ADRs (unless superseded):
  - ADR-0348: build-log marker script.
  - ADR-0353: docs class.
  - ADR-0364: marker inside the phase block.
  - ADR-0387: build-log check unit mode and time skew.
  - ADR-0400: skill rule text moves to references.
- Component / data-ownership map (`docs/`): one component, `src/ravintio-zero`, mirrored to `ravintio-zero/`. The pipeline owns the build log.
