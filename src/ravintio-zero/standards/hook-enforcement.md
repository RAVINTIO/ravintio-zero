---
title: "Hook enforcement"
summary: "What each RAVINTIO enforcement hook does, and which hooks Codex runs."
status: "active"
version: "0.1.0"
---
# Hook enforcement

Read this file when a hook blocks an action. Each block message names it.

## After a block

<!-- rule: ob-hook-after-block --> Never reword, split, encode, or reorder a command to get past a hook block. The rule also holds when the command only writes text and a hook matched a word in it. Use a sanctioned route instead. A sanctioned route is a way to do permitted work that this file or the block message names. A sanctioned route never lifts the block by editing a confirmed design, a hook, or a setting. If no sanctioned route fits, log `Blocked:` and stop.

<!-- rule: ob-hook-write-route --> **File content.** If a guard matches words inside file content, write the file with the Write tool. On a host with no Write tool, use its file edit tool. The route covers file content only and never runs the blocked action. Never move the blocked action into a script. The file tools still pass through their own hooks, such as `gate-write`.

<!-- rule: ob-hook-refusal-all-routes --> **A refusal covers every route.** A refusal on a write covers every route to that write: the Write tool, a heredoc, `tee`, and a redirect. A temp folder such as `/tmp` is no exception. A subagent that finds an open stop in the build log makes no write by another route. This rule changes no guard.

## Claude Code

RAVINTIO installs these deterministic enforcement hooks via `setup.sh`:

- <!-- rule: ob-hook-gate-write --> **gate-write** (PreToolUse: Write, Edit, Bash): Gates every in-project path that is not always permitted. The write needs `plan/current/design.md` AND a declared component match. `plan/current/` also needs `plan/.orchestrator-active`. `plan/` (with `plan/backlog/` and `plan/roadmap/`), `docs/`, and permitted basenames pass. Targets outside the project pass, except in a step session (see the step rule below). A design entry such as `product.yml` has no `/` and has a file extension. It matches the file at the repo root only (0000661).
- **gate-write on Bash** (0000393): For a Bash call, `gate-write` also checks each write target in the command. It reads `>`, `>>`, `>|`, `&>` and `&>>` redirects, the files given to `tee`, and the files given to `sed -i`. The hook skips heredoc bodies. Targets get the same checks as Write and Edit. Limits: a target built from a variable, backtick or `$(...)` passes because its value is unknown. The hook does not read `cp`, `mv`, `dd`, or writes that a script makes. A `cd` with a plain word argument sets the folder for later targets in the same command (0000661). A `cd` with an expansion or no argument makes later relative targets unknown, so they pass.
- <!-- rule: ob-hook-gate-write-worktree --> **gate-write in a step session** (0000842): When `RAVINTIO_INITIATIVE_STEP` is `1`, the real path of the call's `cwd` is the worktree. `gate-write` exits 2 for any Write, Edit, redirect, `tee`, or `sed -i` target whose real path lies outside the worktree. The block names the worktree and the resolved path. The allowed folders are `RAVINTIO_STEP_TMP`, `RAVINTIO_INITIATIVE_CONTROL`, `os.tmpdir()`, `/tmp`, `/private/tmp`, `/var/folders`, and `/dev`. A folder that only shares a prefix, such as `/tmpx`, does not match. Write in the worktree, or put scratch files in the step temp folder. A target inside the worktree keeps the checks above. A session with no step variable keeps its behaviour, and the rule only adds refusals. The limits of the Bash reader stay. A target built from a variable passes. The hook does not read `cp`, `mv`, `dd`, or scripts that write.
- **block-forced-add** (PreToolUse: Bash): Blocks a `git add` or `git stage` that carries `-f`, `--force` or an abbreviation of it. It also blocks a short flag group that contains `f`, such as `-fA`. It also blocks `git -C {dir} add -f`. It blocks the same command inside a subshell, a command substitution, or a brace group. It blocks a segment that holds `$` when the git subcommand is `add`, `stage`, or a variable, because it can't read the value. It also blocks a variable glued to `git`. Write literal paths instead. A commit message that holds `$` still passes. A forced add stages a file that an ignore rule matches, as in initiative 0000238. If you ignore a file on purpose, leave it out. If git must track it, add a negation rule to `.gitignore`. The CI check on `git ls-files -ci --exclude-standard` catches any form the hook misses. Codex runs this guard too.
- <!-- rule: ob-hook-auto-trigger --> **auto-trigger-orchestrator** (UserPromptSubmit): At the start of every session in a RAVINTIO project (`ravintio-zero/` present and `plan/.orchestrator-active` absent), it loads the `ravintio-orchestrator` skill. It does so before the first prompt. It fires once per session and records the session id in `plan/.orchestrator-loaded`. This is the primary trigger mechanism for Claude Code.
- <!-- rule: ob-hook-check-design --> **check-design** (UserPromptSubmit): Injects the local time as `hh:mm` and the active component scope from `design.md` as additional context.
- <!-- rule: ob-hook-check-reply-prefix --> **check-reply-prefix** (Stop): While a run is active, warns when a reply lacks a valid phase or stage prefix and logs the miss to `plan/.prefix-misses.log`. A reply may lead with `hh:mm` before the prefix. The check compares that time with the clock and warns when they differ by more than 2 minutes. It also warns on a status that is not Starting, Resuming, Complete, Question, Blocked, Skipped, Ready, or Restart. `RAVINTIO_REPLY_CLOCK` (`hh:mm`) and `RAVINTIO_REPLY_MARGIN_MIN` override the clock and the margin. The check skips a coordinator session while `plan/.initiative-runner.lock` exists. It never blocks.
- **clock-context** (PostToolUse): Returns the local time as `hh:mm` in `additionalContext` after every tool call. `RAVINTIO_REPLY_CLOCK` (`hh:mm`) replaces the clock for tests. It adds context and never blocks.
- **check-reply-writing** (Stop): Warns when a reply has a sentence over 25 words or a blocklist word. It also flags "I" and "you" in a reply that opens with `hh:mm` and a run prefix. These writing notes run only when `.claude/output-styles/ravintio-writing.md` exists. A note quotes up to 3 sentences, is advisory, and never blocks. The hook also runs the Ready check below.
- <!-- rule: ob-hook-ready-claim --> **Ready check** (in check-reply-writing): In a step session, a reply that claims `I-D Advance: Ready:` runs `initiative-ready.mjs --check`. Unless the check confirms the ready file, the hook blocks the stop. It also blocks a claim whose line names a PR number other than the confirmed one. After the closing push is green, write the file with `initiative-ready.mjs --pr {k}`. Otherwise reply with a `Blocked:` line.
- <!-- rule: ob-hook-commit-msg --> **commit-msg** (git hook): Blocks commits that break `commit-standards.md`. Exit 1 on violation. Use `git commit --no-verify` to bypass intentionally.
- <!-- rule: ob-hook-ratchet-check --> **ratchet-check** (PreToolUse: Write, Edit): While a loop is active (a `plan/current/loop-state-*.md` with `status: active`), blocks writes that remove acceptance-criteria or in-scope lines from `plan/current/` artifacts. Strengthening passes. Intentional weakening needs a human-written `plan/current/.ratchet-approve` line (single-use). Agents must never write that marker.

<!-- rule: ob-hook-exit-codes --> Enforcement failures exit 2 and surface a human-readable message. An unexpected error in an advisory hook exits 0, so it never blocks your session.

**Launcher.** Setup wires every Claude Code hook through `.claude/hooks/enforcement/guard-run.mjs`. The command reads `${CLAUDE_PROJECT_DIR}`, so a changed working directory can't break it. Setup also sets `CLAUDE_BASH_MAINTAIN_PROJECT_WORKING_DIR` to `1` under `env`, so a `cd` lasts only for its own Bash command.

- **Guard mode** runs `gate-write`, `ratchet-check`, `em-dash-guard`, `merge-guard`, and `block-forced-add`. A missing script, a crash, a signal, or any exit other than 0 and 2 becomes exit 2. The message names the script. Claude Code treats exit 1 as non-blocking, so this keeps a broken guard from allowing a call.
- **Missing launcher.** Each guard command ends with ` || exit 2`. If `guard-run.mjs` is missing or `node` is absent, the shell exits 2 and blocks the call. Advisory commands have no suffix, because exit 2 on a Stop or UserPromptSubmit hook blocks the session.
- **Advisory mode** runs the other four hooks. A missing script exits 0 and prints one line that names the script, once for each script.

If a block message reads `guard-run: the hook script {name} is missing`, rerun setup.

## Codex

Codex runs fewer RAVINTIO hooks than Claude Code. Setup wires the two hooks below. You enforce every other rule yourself.

Active hooks, wired in `.codex/hooks.json`:

- <!-- rule: ob-codex-active-merge-guard --> **merge-guard** (PreToolUse: Bash): Blocks any pull request merge command unless it squash-merges your own feature PR into an `initiative/*` base. Merging into `main` is human-only. In a step session with `RAVINTIO_INITIATIVE_QUEUE=1`, it blocks every merge command, because only the merge queue merges a step PR.
- <!-- rule: ob-codex-active-block-forced-add --> **block-forced-add** (PreToolUse: Bash): Blocks the forced-add forms described above. It is the same script that Claude Code runs.

Fallback hooks, which Codex does not run for RAVINTIO. Follow each rule as an instruction:

- <!-- rule: orc-codex-fallback-gate-write --> **gate-write**: Before you write any file, confirm that `plan/current/design.md` exists and that the path belongs to a declared component. `plan/current/` also needs `plan/.orchestrator-active`. `plan/`, `docs/`, and always-permitted basenames pass. Never write application code without a confirmed design.
- **ratchet-check**: While a loop is active (a `plan/current/loop-state-*.md` with `status: active`), never remove acceptance-criteria or in-scope lines from `plan/current/` artifacts. Never write `plan/current/.ratchet-approve`.
- <!-- rule: ob-codex-fallback-em-dash-guard --> **em-dash-guard**: Write no em dash (U+2014) in RAVINTIO prose paths.
- **auto-trigger-orchestrator**: At the start of every session in a RAVINTIO project (`ravintio-zero/` present and `plan/.orchestrator-active` absent), load the `ravintio-orchestrator` skill before the first prompt.
- <!-- rule: ob-codex-fallback-orchestrator-presence --> **check-orchestrator-presence**: In strict mode (`plan/.orchestrator-strict` present), load the orchestrator and write your session ID to `plan/.orchestrator-ack` before you act. A step session gets no strict banner while `plan/.suite-running` names a live process. The test runners write that git-ignored marker with their pid and remove it on exit. This stops an ack prompt from changing a tracked file mid-run (0000548 ADR-0344).
- **check-design**: At the start of each prompt, read the active component scope in `plan/current/design.md`.
- **check-reply-prefix**: Begin every reply in an active run with a valid prefix, as the reply conventions in the boot file describe.
- **clock-context**: Write every time from the latest clock hook value or `date +%H:%M`. Never estimate a time.
- **check-reply-writing**: Keep sentences under 25 words and avoid the blocklist words in `standards/writing-standards.md`. In a run reply, name each actor by role and never use "I" or "you". In a step session, run `initiative-ready.mjs --check` before a `Ready:` reply, and send that reply only on exit 0.
- **commit-msg** (git hook): Blocks commits that break `commit-standards.md`. Exit 1 on violation. Use `git commit --no-verify` to bypass intentionally.

<!-- rule: orc-codex-trust --> Project hooks run only after a person trusts them. Run `/hooks` in Codex to review and trust the RAVINTIO hooks. Until a person trusts them, nothing blocks a merge or a forced add, including in `codex exec`. Never run a pull request merge command against `main` yourself.
