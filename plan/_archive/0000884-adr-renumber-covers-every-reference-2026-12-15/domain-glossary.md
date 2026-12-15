---
title: "Domain Glossary - ADR renumber covers every reference"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - ADR renumber covers every reference

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000884-adr-renumber-covers-every-reference
**Version:** 0.219.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Collision | A PR file that holds an ADR number or a backlog id that another file in the merged tree also holds. | id clash | ravintio-zero |
| Renumber | The change that gives a colliding PR file the next free id and rewrites the PR's lines that cite the old id. | none | ravintio-zero |
| Warning | A line that names an added line that still holds an old id after the renumber. | none | ravintio-zero |
| Skipped | A collision that the agent already fixed by renaming the PR file. | none | ravintio-zero |
| Unresolved | A collision that the renumber cannot fix because `git mv` fails. | none | ravintio-zero |
