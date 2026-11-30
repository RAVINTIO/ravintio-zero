---
title: "Domain Glossary - Ship writes a retrospective in every step"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Ship writes a retrospective in every step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Version:** 0.176.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Retrospective record | A blameless file in `plan/retrospectives/` for one shipped run or one delivered initiative | record | ravintio-zero |
| Ready file | The file `$RAVINTIO_INITIATIVE_CONTROL/ready`, which holds the PR number of a finished step | `ready` | ravintio-zero |
| Read-back | A read of the ready file after the write, to confirm it holds the PR number | none | ravintio-zero |
| Step table | The `## Steps` table of `initiative.md`, with one feature id for each step | chart steps | ravintio-zero |
| Retro gap | A step whose feature id has no file starting with it in `plan/retrospectives/` | none | ravintio-zero |
