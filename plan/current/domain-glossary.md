---
title: "Domain Glossary - Setup ignores the initiative ack in consumers"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Setup ignores the initiative ack in consumers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Version:** 0.159.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Initiative ack | The file `plan/.initiative-ack`, which the initiative skill writes to silence the strict-mode banner in the human's session. | ack | ravintio-zero |
| Required ignore line | A line that setup guarantees in a consumer's root `.gitignore`. | required line | ravintio-zero |
| Consumer repo | A repo that installs the pack with `setup.sh` or `setup.ps1`. | consumer | ravintio-zero |
