---
title: "Domain Glossary - Route a human approval to a stopped step"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Route a human approval to a stopped step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Version:** 0.177.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Approval | The human's recorded decision on a stop, held as a proposal status change and a `Resolved:` line | none | ravintio-zero |
| Stopped step | A step session that ended on a `Blocked:` line and waits for a human decision | none | ravintio-zero |
| Coordinator | The session that talks to the human and runs the initiative skill | initiative session | ravintio-zero |
| Step worktree | The git worktree at `plan/.initiative-worktrees/step-{n}/` where one step runs | none | ravintio-zero |
