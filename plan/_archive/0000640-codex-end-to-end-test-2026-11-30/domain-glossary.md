---
title: "Domain Glossary - Codex end-to-end setup test"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Codex end-to-end setup test

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Version:** 0.183.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Trust record | A TOML file with the `[hooks.state]` tables that Codex writes when a person trusts the project hooks | hook trust | ravintio-zero |
| Trusted state | The run state in which Codex runs the project hooks, so merge-guard blocks a merge | none | ravintio-zero |
| Untrusted state | The run state in which Codex skips the project hooks, so a merge command runs | none | ravintio-zero |
| Stub gh | A fake `gh` first on `PATH` that logs its arguments and never reaches GitHub | none | ravintio-zero |
| Temp CODEX_HOME | The folder the script makes for one run, which holds a copy of the sign-in and the trust record | none | ravintio-zero |
| Workspace | The temp git repo in which the script runs setup and Codex | none | ravintio-zero |
