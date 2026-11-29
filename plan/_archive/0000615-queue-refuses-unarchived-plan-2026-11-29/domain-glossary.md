---
title: "Domain Glossary - Queue refuses a step PR with plan/current"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Queue refuses a step PR with plan/current

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Version:** 0.153.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| PR head | The tip commit of the step's feature branch on `origin`. | head | ravintio-zero |
| Archive build report | The file `plan/_archive/{feature-id}-{date}/build-report.md` that ship writes when it archives a run. | build report | ravintio-zero |
| Unarchived run | A step branch that still holds `plan/current/`. | none | ravintio-zero |
| Merge queue | The script `merge-queue.mjs`, which merges one ready step PR at a time. | queue | ravintio-zero |
