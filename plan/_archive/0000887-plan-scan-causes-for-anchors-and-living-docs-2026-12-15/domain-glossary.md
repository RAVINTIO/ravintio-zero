---
title: "Domain Glossary - Plan scan causes for anchors and living docs"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Plan scan causes for anchors and living docs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Version:** 0.216.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Cause | One bullet in `test-impact-causes.md`. It names a trigger and the greps to run. | scan cause | ravintio-zero |
| Test impact scan | The plan step that greps the tests for each cause that a run triggers. | scan | ravintio-zero |
| Anchor | An HTML comment `<!-- rule: {id} -->` that names a rule. | rule anchor | ravintio-zero |
| Rule text | The text from an anchor to the next anchor, a blank line, or a heading. | none | ravintio-zero |
| Sub-label | A bold label inside a cause bullet, such as `Non-suite file`. It adds a named case with no new line. | none | ravintio-zero |
| Scan cap | The limit of 25 non-blank lines for the scan section plus the reference file. | none | ravintio-zero |
| Living doc | A file under `docs/` that the run keeps current. | none | ravintio-zero |
