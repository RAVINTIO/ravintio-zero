---
title: "Discovery - 0000900-doc-trigger-guards"
summary: "Raw discovery findings for step 24."
---
# Discovery - 0000900-doc-trigger-guards

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds earlier runs |
| Git pre-flight | `feat/0000900-doc-trigger-guards`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.227.0`
- Prior features (`plan/_archive/`): 0000897 and 0000898 (2026-12-15), 0000899 (2026-12-16)
- Constraining ADRs (unless superseded): ADR-0378, ADR-0380, ADR-0391 (living doc checks), ADR-0390 (Ready check)
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`, mirrored in `src/ravintio-zero/`

## Entry checks

All three entries are still open in the code at `c3e164ac`.

| Entry | Finding |
|-------|---------|
| 0000807 | `runShip` in `docs-check.mjs` calls `loadManifests(root)`, which reads the working tree |
| 0000808 | `globToRegex` in `docs-rules.mjs` builds its `RegExp` with no `s` flag |
| 0000804 | `check-reply-writing.mjs` accepts any confirmed PR number for a Ready claim |
