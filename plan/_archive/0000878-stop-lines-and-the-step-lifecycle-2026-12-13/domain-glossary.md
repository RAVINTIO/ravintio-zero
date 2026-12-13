---
title: "Domain Glossary - Stop lines and the step lifecycle"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Stop lines and the step lifecycle

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Version:** 0.213.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Stop line | A `Blocked:` or `Question:` line in a step build log. | stop | ravintio-zero |
| Resolved line | A line that clears the open stop lines above it. It may carry a list marker, an `hh:mm` time, and a short prefix. | none | ravintio-zero |
| Result event | The last JSON event of a `claude -p` stream. It has `type` set to `result`. | result | ravintio-zero |
| Ended session | A step session that wrote its result event and has not exited. | none | ravintio-zero |
| Phase event | A watcher event for one step and one phase, keyed by its prefix and status. | event | ravintio-zero |
| Worktree suite | A suite run that starts inside a step worktree and not in a clean clone. | none | ravintio-zero |
