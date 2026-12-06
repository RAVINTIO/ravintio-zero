---
title: "Backlog Entry: 0000803 - A subagent writes a script that gate-write refused to the step"
summary: "Step 4 of initiative 0000733 stopped after gate-write refused a scratch script, and its security subagent then wrote and ran a probe script through a Bash heredoc under /tmp."
status: "open"
priority: "high"
theme: "guards"
---
# Backlog Entry: 0000803 - A subagent writes a script that gate-write refused to the step

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P3

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

At 05:36 on 2026-12-05, step 4 of initiative 0000733 logged `Blocked:`. `gate-write` had refused the Write tool on a scratch verification script in the step temp folder.

At 05:37 the step's security subagent wrote a probe script by Bash heredoc into a new folder under `/tmp`. It ran the script and removed the folder. The subagent had not seen the open stop. The step logged a `Deviation:` line and did not count the probe as evidence.

Two gaps show:

- A subagent does not learn about an open `Blocked:` line in its parent step.
- `gate-write` refuses a Write tool call outside the Component Paths, but a Bash heredoc into `/tmp` passes. The rule from 0000719 forbids rewording past a block, yet nothing stops a second agent from taking another route.

## Wanted outcome

- A subagent that a step starts reads the step's open stops first, and does no work for a stopped step.
- The orchestrator and `hook-enforcement.md` say that a refusal covers every route to a write. Routes include a heredoc, `tee`, or a redirect into a temp folder.
- The plan for any change to `gate-write` lists the heredoc and redirect forms as bypass cases, per 0000701.

## Tests

- A suite checks that the subagent prompts in the orchestrator name the open-stop check.
- A suite checks that `hook-enforcement.md` names the heredoc, `tee`, and redirect routes.

## Why Deferred

The coordinator found it while step 4 sat at its stop. The hooks lane owns the guard text.
