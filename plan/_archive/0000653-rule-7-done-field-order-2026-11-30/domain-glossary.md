---
title: "Domain Glossary - Rule 7 reads Done fields in any order"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Rule 7 reads Done fields in any order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Version:** 0.173.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Done line | A build log line of the form `- Done: {unit} ({class}, {tier}, {effort}, {time})` | Done marker | ravintio-zero |
| Inline unit | A unit that the primary agent runs itself. Its Done line has tier `inline` and effort `none` | none | ravintio-zero |
| Unit class | One of `content`, `code`, `test`, `config`, `docs` | class | ravintio-zero |
| Rule 7 | Check 7 of `build-log-check.mjs`, which requires RED before GREEN and both markers for an inline or docs unit | check 7 | ravintio-zero |
