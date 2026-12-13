---
title: "Domain Glossary - Ids stay unique during a run"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Ids stay unique during a run

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Version:** 0.213.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Counter | The file `plan/backlog/.next-id` or `docs/adr/.next-id` that holds the next free id. | next-id file | ravintio-zero |
| Sibling counter | The same counter file in another worktree of the same repo. | none | ravintio-zero |
| Base counter | The counter on the initiative branch on `origin`. | none | ravintio-zero |
| Open entry | A folder under `plan/backlog/` that holds a backlog entry. | none | ravintio-zero |
| Slug | The kebab-case part of an entry folder name after the id. | none | ravintio-zero |
