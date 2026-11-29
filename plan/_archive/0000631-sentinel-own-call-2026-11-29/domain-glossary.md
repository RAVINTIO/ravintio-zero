---
title: "Domain Glossary - P0 writes the sentinel in its own call"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - P0 writes the sentinel in its own call

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000631-sentinel-own-call
**Version:** 0.156.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| sentinel | The file `plan/.orchestrator-active` that holds the feature id and marks an active run. | orchestrator marker | ravintio-zero |
| gate-write | The hook that blocks a write to `plan/` while no sentinel and no design allow it. | none | ravintio-zero |
| call | One tool invocation, such as one Bash command. | tool call | ravintio-zero |
