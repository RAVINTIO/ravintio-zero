---
title: "Domain Glossary - Plan scan causes for doc readers and pins"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Plan scan causes for doc readers and pins

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Version:** 0.222.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Test impact scan | The plan step that greps the tests for each suite that an edit can break. | scan | ravintio-zero |
| Cause | One bullet of `test-impact-causes.md`. It says what to grep when a run edits a kind of file. | none | ravintio-zero |
| Line window | A fixed range of lines that a suite reads, such as `sed -n 1,200p` or `head -n 200`. | line range | ravintio-zero |
| Discovery rule | The `is_known_file` check in `run-tests.sh`. It decides which files the runner treats as suites. | none | ravintio-zero |
| Human stop | A planned stop where the initiative waits for the human before it goes on. | planned stop | ravintio-zero |
