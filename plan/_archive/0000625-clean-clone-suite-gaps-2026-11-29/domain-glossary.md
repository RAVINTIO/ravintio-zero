---
title: "Domain Glossary - Clean-clone suites set up what they need"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Clean-clone suites set up what they need

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000625-clean-clone-suite-gaps
**Version:** 0.163.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Clean clone | A fresh `git clone` of HEAD. It holds committed files only and sets no local git config. | clean-clone run | `ravintio-zero` |
| Named skip | A `SKIP:` line that states why a check did not run. | none | `ravintio-zero` |
| Baseline failure | A suite that fails on the base commit and sits in `baseline-failures.md`. | known failure | `ravintio-zero` |
| `new:` line | A `baseline-failures.mjs check` line for a failure that the baseline does not list. | none | `ravintio-zero` |
| `PIN_BASE_REF` | An environment variable that names the ref AC-3 of the merge-guard pin suite diffs against. | none | `ravintio-zero` |
