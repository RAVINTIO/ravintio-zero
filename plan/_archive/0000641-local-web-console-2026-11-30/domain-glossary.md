---
title: "Domain Glossary - Optional local web console"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Optional local web console

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000641-local-web-console
**Version:** 0.183.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Console | The optional localhost web page and the server that feeds it. | web console | ravintio-zero |
| Reader | A function that reads files the driver or a step wrote and returns data. It writes nothing. | none | ravintio-zero |
| Control | A POST endpoint that runs an existing script. | none | ravintio-zero |
| Token | A random string the server prints at start. Every request must carry it. | console token | ravintio-zero |
| Read-only mode | A start option that turns off every control. | none | ravintio-zero |
| Driver | The `initiative-run.mjs` process that starts the steps. | runner | ravintio-zero |
| Step | One feature of an initiative that runs in its own worktree. | none | ravintio-zero |
| Gated run view | The console view of a single run in `plan/current/` outside an initiative. | none | ravintio-zero |
