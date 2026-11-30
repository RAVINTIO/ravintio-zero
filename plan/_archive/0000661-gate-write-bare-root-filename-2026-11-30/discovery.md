---
title: "Discovery - 0000661-gate-write-bare-root-filename"
summary: "Raw discovery-pass findings for step 37 of initiative 0000613."
---
# Discovery - 0000661-gate-write-bare-root-filename

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000661-gate-write-bare-root-filename`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.181.0`
- Prior features (`plan/_archive/`): latest are 0000655, 0000657, and 0000659 on 2026-11-30
- Constraining ADRs: 0000393 ADR-001 (gate-write shell tokenizer), 0000164 ADR-002 (project-root check)
- Component map: pack hook `gate-write.mjs` in `src/ravintio-zero/` and `ravintio-zero/`, identical trees
- Repo instructions: four files in `ravintio-overrides/instructions/`
