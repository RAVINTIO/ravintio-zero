---
title: "Domain Glossary - Queue resolves living doc conflicts"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Queue resolves living doc conflicts

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Version:** 0.163.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Living doc | A file under `docs/` or `src/{id}/docs/` that describes the present system and carries a `Last updated:` line. | none | ravintio-zero |
| Allowlist | The paths `shared-files.mjs` resolves in a conflicted base merge. | shared files | ravintio-zero |
| Hunk | One conflict region that `git merge-file --diff3` marks. | none | ravintio-zero |
