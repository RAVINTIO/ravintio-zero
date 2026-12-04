---
title: "Discovery - 0000644-governed-living-docs"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000644-governed-living-docs

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | standard-iterative |
| Detection signal | `plan/_archive/` holds prior runs |
| Git pre-flight | `feat/0000644-governed-living-docs`, cut by the driver |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.187.0`
- Prior features (`plan/_archive/`): 0000643 Langfuse skill evaluation is the newest.
- Constraining ADRs: the ADR set in `docs/adr/`.
- Component map: one component, `ravintio-zero`.

## Step findings

- `docs/` holds 6 living docs, `.migration-map.json`, and about 380 ADRs.
- `docs/architecture-overview.md` holds about 12,700 words and `docs/decisions-index.md` about 13,700.
- About 57 test suites name a file under `docs/`.
- `gate-write.mjs` already parses write targets for Write, Edit, Bash, PowerShell, and patches.
- `shared-files.mjs` resolves `Last updated:` conflicts in living docs. Consumer repos may still hold that line.
- Queue items for this step: `eval-run-ignores-source-plan`, `favour-latest-releases`.
- Pending migration 0008 has no chart row.
