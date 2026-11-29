---
title: "Domain Glossary - 0000638-refuse-boot-file-link"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.172.0"
---
# Domain Glossary - 0000638-refuse-boot-file-link

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Version:** 0.172.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Boot file | The file a tool reads first in a repo. Setup writes `CLAUDE.md` for claude-code and `AGENTS.md` for codex. | none | ravintio-zero |
| Link | A symbolic link, or a Windows reparse point such as a junction. | symlink | ravintio-zero |
| Refusal line | The fixed output line that setup prints when it skips a write because of a link. | none | ravintio-zero |
