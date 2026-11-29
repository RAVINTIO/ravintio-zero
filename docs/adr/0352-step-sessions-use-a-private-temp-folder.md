---
title: "ADR 0352: Step sessions use a private temp folder"
summary: "Each step session gets a temp folder in its worktree and runs in the sandbox. The driver deletes nothing outside the repo."
status: "accepted"
component: "ravintio-zero"
version: "0.1.2"
feature: "0000583-step-temp-cleanup-after-merge"
---
# ADR-0352 - Step sessions use a private temp folder

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000583-step-temp-cleanup-after-merge
**Component:** ravintio-zero
**File:** `docs/adr/0352-step-sessions-use-a-private-temp-folder.md`
**Date:** 2026-11-18T08:56:11Z
**Revised:** 2026-11-26, after the human changed the scope of step 38. Revised again 2026-11-29 for feature 0000621-working-step-sandbox.

## Context

On 2026-11-14 the temp folder held 10,528 leaked entries and the disk filled. The first version of this ADR had the driver delete `/tmp/step{n}*` by name after each merge. On 2026-11-18 the driver suites ran that code against the real `/tmp`. They deleted about 2.4 GiB of another project's `/tmp/step1*` and `/tmp/step2*` files.

Nothing keeps a step session inside its worktree. The driver runs it with `--permission-mode auto`, and that check sees only the top-level command.

## Decision

Each step session keeps its scratch inside its own worktree. Nothing in the pack deletes by name in a shared folder.

- The driver creates `{worktree}/.t` and sets `TMPDIR` and `GIT_CEILING_DIRECTORIES` to it for the session and its suites.
- `.gitignore` lists `.t/`.
- The driver stops with `I-C Run: Blocked:` if the folder path leaves less than 20 characters below the macOS 104-character Unix socket limit.
- After the queue merges a step, the driver removes the worktree and runs `git worktree prune`. That removes the scratch.
- The test runner sets `TMPDIR` to a private folder for every suite. Each suite that makes a temp folder removes it with a trap on `EXIT` and exits on `TERM`, `INT`, and `HUP`.
- The implement skill and the testing standards tell the agent to put scratch under `$TMPDIR`.
- A test fails any pack script that removes a path in a shared temp folder.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Delete `step{n}*` in the shared temp folder after each merge (the first version) | Clears old paths | Deleted another project's files on 2026-11-18 | Removes paths the driver does not own |
| A cron job that clears old `ravintio_*` entries | Also clears old leaks | Runs outside the repo and ignores step numbers | The repo cannot test it |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Driver temp folder and worktree removal. Runner `TMPDIR`. Traps in five suites. Standards and skill text. |

## Consequences

**Positive:**
- A merged step leaves no scratch, because removing the worktree removes it.
- The driver and its suites cannot delete a path outside the repo.

**Negative:**
- A repo path longer than 83 characters stops the driver.

**Risks:**
- The Claude Code Bash tool sets `TMPDIR` to `/tmp/claude-{uid}` in every command. Session scratch can land there, outside the worktree.
- Scratch from earlier runs stays where it is. This ADR does not remove it.

## Related ADRs

- ADR-0326 - extends

## Supersedes

- None.

## Superseded By

- None.

## Revision

**2026-11-26 (coordinator fix, classification: subtractive).** The driver no longer passes sandbox settings. In steps 36 and 37 the sandbox blocked `git push` over SSH and `mktemp`. Neither step could ship. A probe with Claude Code 2.1.332 showed that the Bash tool sets `TMPDIR` to `/tmp/claude-{uid}` whatever the driver passes. Suites that a session runs through Bash can still write scratch outside `.t`. The driver still deletes nothing outside the repo.

**2026-11-29 (feature 0000614-step-temp-variable, classification: additive).** The driver also sets `RAVINTIO_STEP_TMP` to `{worktree}/.t`. The Claude Code Bash tool replaces `TMPDIR` but keeps a variable with this name. The test runner makes its run folder under `$RAVINTIO_STEP_TMP` when that variable names an existing folder. It also sets `GIT_CEILING_DIRECTORIES` to the run folder, so a suite that expects no git repository sees none. The implement skill and the testing standards tell the agent to put scratch under `$RAVINTIO_STEP_TMP`. A workspace helper calls `require_workspace`, so a `mktemp` that returns nothing stops the suite. On 2026-11-26 that failure let suites commit fixtures into two step branches.

**2026-11-29 (feature 0000621-working-step-sandbox, classification: additive).** The sandbox returns as an opt-in. `RAVINTIO_STEP_SANDBOX=1` makes the driver pass `--settings` to each step session and each resume. Any other value passes none, so the default does not change.

`step-sandbox-settings.mjs` builds the value. It enables the sandbox and sets `allowUnsandboxedCommands` to false. It allows the network host `github.com` and the socket that `SSH_AUTH_SOCK` names. It allows writes to the worktree, its git folder, the control folder, and `.t`. A sandboxed start prompt and continue prompt also tell the session to stop with a `Blocked:` line. The line names the path if a write outside those folders fails.

The probe `step-sandbox-probe.mjs` runs one real `claude -p` session with the same settings. On 2026-11-29 it ran on Claude Code 2.1.332 on macOS with an SSH agent. All four checks passed:

- `push` sent a throwaway branch to `origin` and deleted it.
- `mktemp` made a folder under `.t`.
- A write to `/tmp` failed.
- A write to the home folder failed.

The same commands outside the sandbox report both writes as allowed. The probe therefore tells the two cases apart. It covers one version. The sandbox stays off by default until the probe passes on each supported version.
