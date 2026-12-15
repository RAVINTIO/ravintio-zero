---
title: "Domain Glossary - Prose check friction"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Prose check friction

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Version:** 0.224.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Prose check | `prose-check.mjs`, which tests Markdown and commit messages against the writing standard. | writing check | ravintio-zero |
| Docs check | `docs-check.mjs` with `docs-rules.mjs`, which tests a governed doc against its manifest. | none | ravintio-zero |
| Prose baseline | `plan/state/prose-baseline.json`, which holds the allowed count of each rule per file. | none | ravintio-zero |
| Fork | One row of the `## Decisions` table in the initiative chart. | decision row | ravintio-zero |
| Fenced decision line | A `Decision applied (initiative chart):` line inside a code fence in the build log. | none | ravintio-zero |
| Shared function | A function that `prose-rules.mjs` exports and `docs-rules.mjs` imports. | none | ravintio-zero |
