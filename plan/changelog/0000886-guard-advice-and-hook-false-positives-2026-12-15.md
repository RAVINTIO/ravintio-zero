# Changelog (0000886-guard-advice-and-hook-false-positives, 15 Dec 2026)

**Feature:** Guard advice and hook false positives
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `rm-shell-guards` in `roadmap-standards.md` no longer says to put a guarded command in a script. It says a script never runs an action that a guard blocks, and names the tasks a script may hold.
- `ravintio-zero/tests/helpers/scratch-repo.sh` builds a scratch repo under the suite scratch folder. It refuses any other target and passes no force flag. The dispatch standard and both skeleton prompts name it.
- Start action 4 saves the baseline output in a `mktemp -d` folder in `$TMPDIR`. The hook `gate-write` blocks a worktree path before the design exists.
- `block-forced-add.mjs` removes inert quoted text from a `gh pr` or `gh issue` segment before it checks the segment. A PR title that names `git add` now passes.
- ADR-0409 records the decision. Three suites cover the text rules, the helper, and the hook.
- This step builds backlog entries 0000766, 0000779, 0000682, and 0000683.

## Why

A `gh pr create` call blocked because its title quoted `git add`. Four units lost probes because each built a scratch repo with a variable in an add command. The baseline output hit `gate-write` before the design existed. The script advice could read as a way round a guard. The chart row keeps both guards as strict as before.

## Deviations

- Entry 0000682 offered two fixes. The step took the one that widens nothing and left `gate-write` unchanged.
- The plan named `/tmp` for the baseline output. The step uses `$TMPDIR` from `mktemp -d`, because rule `scratch-under-tmpdir` bars a hard-coded `/tmp` path. The plan artifacts name `$TMPDIR`.
- The security review found a bypass in the first quote scanner. An ANSI-C quote with an escaped closing quote hid a command substitution. P3 fixed it and added REQ-010.

## Validation results

- The full suite passed in a clean clone: 663 feature suites and 19 regression suites, 0 failed. The baseline had no failures.
- Security review: overall risk low. One high finding, fixed in P3.
- `docs-check.mjs check`, `docs-check.mjs ship`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None.
