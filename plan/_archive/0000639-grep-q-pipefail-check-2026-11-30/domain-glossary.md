---
title: "Domain Glossary - 0000639-grep-q-pipefail-check"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.182.0"
---
# Domain Glossary - 0000639-grep-q-pipefail-check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Version:** 0.182.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Hit | A line in a suite that sets `pipefail` and pipes into `grep` with a quiet option. | none | ravintio-zero |
| Reviewed row | An entry in the style test that lists one hit left in place, with a reason. | exception | ravintio-zero |
| Quiet option | A `grep` option cluster that holds `q`, or `--quiet` or `--silent`. `grep` exits at its first match. | none | ravintio-zero |
