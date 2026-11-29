---
title: "Domain Glossary - Plan lists both test trees for a new test"
summary: "Terms used in step 14."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Plan lists both test trees for a new test

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000627-plan-names-both-test-trees
**Version:** 0.159.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Source copy | The copy of a pack file under `src/ravintio-zero/`. The installed copy is under `ravintio-zero/`. | source-tree copy | ravintio-zero |
| Sync check | `sync-installed.mjs --check`, which fails on a file in one tree and not the other. | none | ravintio-zero |
| Test impact scan | The plan step that greps for tests a unit can break. | scan | ravintio-zero |
