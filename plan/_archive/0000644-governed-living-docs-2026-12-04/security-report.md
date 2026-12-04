---
title: "Security report - 0000644-governed-living-docs"
summary: "Findings of the security review."
---
# Security report - 0000644-governed-living-docs

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| Ship read the working tree, so an uncommitted edit hid an ADR rewrite | `scripts/docs-check.mjs` | High | Fixed. Ship reads commits. |
| `init` followed a nested link and wrote outside the repo | `scripts/docs-check.mjs` | High | Fixed. `init` checks each folder. |
| A branch that deleted the schema turned ship off | `scripts/docs-check.mjs` | Medium | Fixed. Ship fails it. |
| `--staged` and `--files` could skip a breach | `scripts/docs-check.mjs` | Medium | Fixed. |
| Slow patterns on long headings and many wildcards | `hooks/enforcement/docs-rules.mjs` | Medium | Fixed. |
| A look-alike manifest folder passed the write rule | `hooks/enforcement/docs-rules.mjs` | Low | Fixed. |
| A branch can weaken its own manifest | `docs/manifest/` | Low | Not mitigated. Backlog entry 0000725. |
| A code span can hide a history marker | `hooks/enforcement/docs-rules.mjs` | Low | Not mitigated. ADR-0378 accepts it. |

## Areas

- **Injection:** the script calls git with an argument list, and refuses a base ref that starts with a dash.
- **Credentials:** the change reads and writes none.
- **Path traversal:** the check never reads through a link, and `init` never writes through one.
- **Dependencies:** the change adds no package.
- **Data exposure:** breach lines quote doc text, which the repo already holds.
- **Guard change:** the `gate-write` rule only adds a block. A failed import of the rule module blocks the call.

## Risk register

The code mitigates R-004, because every existing `gate-write` suite passes. Tests and the docs edit pass mitigate R-001, R-002, R-003, and R-005.

## Overall rating

Low. No critical or high finding stays open.
