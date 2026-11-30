---
title: "Domain Glossary - Activation waits for the first CI check"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Activation waits for the first CI check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Version:** 0.177.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Activation PR | The coordinator PR that writes the active initiative into the initiative branch | activate PR | ravintio-zero |
| First check | The first CI check that GitHub lists on the activation PR | none | ravintio-zero |
| Wait limit | The seconds the script polls for a first check before it blocks | none | ravintio-zero |
