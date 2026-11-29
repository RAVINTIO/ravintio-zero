---
title: "Domain Glossary - 0000620-scan-cause-anchor-edits"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - 0000620-scan-cause-anchor-edits

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000620-scan-cause-anchor-edits
**Version:** 0.156.0

> The ubiquitous language for this feature.

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Rule anchor | An HTML comment of the form `<!-- rule: {id} -->` that a test uses to find a rule. | anchor | ravintio-zero |
| Cause | One bullet in `test-impact-causes.md` that says which greps a run triggers. | none | ravintio-zero |
| Test impact scan | The plan step that greps the tests for each cause a run triggers. | scan | ravintio-zero |
| Ratchet suite | A suite that compares the assertion count of a feature suite with its regression copy. | none | ravintio-zero |
