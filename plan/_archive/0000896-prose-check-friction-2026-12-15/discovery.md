---
title: "Discovery - 0000896-prose-check-friction"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000896-prose-check-friction

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. Assumed without asking. |
| Git pre-flight | `feat/0000896-prose-check-friction`, cut by the initiative driver from the initiative branch. The human confirmation is not asked in a step session. |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.224.0`
- Prior features (`plan/_archive/`): 0000895, 0000898, 0000890, 0000888, 0000886 and earlier runs of initiative 0000876.
- Constraining ADRs (unless superseded): none read for this change.
- Component / data-ownership map (`docs/`): the pack component `src/ravintio-zero/` owns the scripts, hooks, standards, skills, and tests. `ravintio-zero/` and `.claude/` hold installed copies.

## Findings for this step

- Step 20 of initiative 0000876 builds five backlog entries: 0000686, 0000703, 0000695, 0000705, and 0000727. Entries 0000686 and 0000703 ask for the same change, so the step builds it once.
- Entries 0000686 and 0000703: the phase skills do not tell a phase to run `prose-check.mjs check --files` on a new record before its first commit. Only the implement skill names the check, and only for the pack repo.
- Entry 0000695: check 9 of `build-log-check.mjs` reads each `Decision applied (initiative chart):` line, fenced or not. `prose-check` skips fenced text. The orchestrator P0 start actions do not name the fenced line.
- Entry 0000705: the Chart-time decisions section of `roadmap-standards.md` has no wording rule for a fork. Its second option, a prose check that skips a `Decision applied` line, widens a check. The chart row for this step rules that option out.
- Entry 0000727: `docs-rules.mjs` and `prose-rules.mjs` split sentences and find passive voice with separate code. The docs check allows 20 words in an ordered list item. The prose check allows 25 everywhere. The two passive patterns differ in the verb forms and the participle lists.
- The chart row for step 20 reads "Keep each prose rule as strict as today. Share code only. Prose baseline counts must not fall." The shared function must give no weaker result for either check.
- Both hook trees hold identical copies of `prose-rules.mjs` and `docs-rules.mjs` at the base commit. The skill files total 1636 lines against the cap of 1720.
- The first `mktemp` call put its folder under the worktree `.t/`. The step removed it and used `/tmp` for the baseline output.
- No queue folder exists at `plan/.initiative-queue/`.
- `plan/.orchestrator-strict` exists. The step writes `plan/.orchestrator-ack` in the discovery commit.
