---
title: "Domain Glossary - Plan rules for guards and P3 runs"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Plan rules for guards and P3 runs

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Version:** 0.223.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Guard | A fail-closed check, such as a hook that blocks a command or a write. | hook check | ravintio-zero |
| Free-text guard | A guard that matches text that a person or program writes, such as a reply. | none | ravintio-zero |
| Working tree read | An input that a guard reads from files on disk and not from a commit. | none | ravintio-zero |
| P3 run method | The way that P3 runs the software to check a criterion. | none | ravintio-zero |
| Driving script | A script that starts the software so that P3 can watch its behaviour. | none | ravintio-zero |
| Branch-point reads | The table in the execution plan that lists each edited file and the commit read. | none | ravintio-zero |
