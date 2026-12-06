---
title: "Discovery - 0000749-hook-rejects-ready-without-file"
summary: "Raw discovery findings for the hook that rejects a Ready reply with no ready file."
---
# Discovery - 0000749-hook-rejects-ready-without-file

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000749-hook-rejects-ready-without-file`, cut by the driver at dfa13bbf, the initiative tip |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`, `docs/about.md`): `0.201.0`
- Prior features: step 12 (0000745), step 13 (0000746), step 11 (0000744) of initiative 0000733
- Constraining ADRs: ADR-0304 (`initiative-ready.mjs`), ADR-0285 (reply writing check)
- Components: `ravintio-zero`, a component pack. Source in `src/ravintio-zero/`, mirrored to `ravintio-zero/`.
- Current behaviour:
  - `check-reply-writing.mjs` is an advisory Stop hook. It never blocks.
  - It exits early if the writing output style is absent.
  - It checks at most 20000 characters of the reply.
  - `initiative-ready.mjs --check` exits 0 only if the ready file holds a PR number.
  - Setup already wires the hook on `Stop` for Claude Code. Codex does not run it.
