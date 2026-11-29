---
title: "Domain Glossary - 0000619-activate-accepts-early-branch"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - 0000619-activate-accepts-early-branch

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Version:** 0.162.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Early branch | An `initiative/{id}-{slug}` branch that the human cuts and pushes before the chart exists | none | ravintio-zero |
| Named draft | A draft `initiative.md` at a path that the human passes to `initiative-activate.mjs` | draft path | ravintio-zero |
| Draft | An `initiative.md` with status `charted`, in a folder named `{id}-{slug}` | chart draft | ravintio-zero |
