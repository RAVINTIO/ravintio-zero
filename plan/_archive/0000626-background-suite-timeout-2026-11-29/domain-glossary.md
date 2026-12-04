---
title: "Domain Glossary - Background suite runs pass a long timeout"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Background suite runs pass a long timeout

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Version:** 0.153.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| background run | A command that the host runs detached and reports on exit. | background command | ravintio-zero |
| timeout | The limit in milliseconds after which the host stops a command. | none | ravintio-zero |
| baseline run | The suite run on the base commit at P0. | P0 baseline | ravintio-zero |
| clean-clone run | The suite run in a fresh clone of `HEAD` at P3. | P3 clean clone | ravintio-zero |
