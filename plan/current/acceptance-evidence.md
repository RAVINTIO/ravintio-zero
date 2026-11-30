# Acceptance evidence - 0000643-langfuse-skill-evaluation

## Checks

- Full suite in a clean clone after the P3 fixes: 576 feature suites and 19 regression suites passed, 0 failed.
- Baseline on the base commit: 0 failures. No inherited suite and no new failure.
- The first full run stopped on the pre-flight, because `run-tests.sh` did not list the new `.mjs` helper. The step listed it in both trees and the rerun passed.
- `consistency-check.mjs`, `sync-installed.mjs --check`, `prose-check.mjs check`, `archetype-gates.mjs`, and `initiative-queue.mjs check --step 30` exit 0.
- Self-corrections: 1 cycle. The security review found three Medium findings. The fix commits are 3cbb2452 and 7adcf878. The postmortem is `plan/postmortems/2026-11-30-guard-fix-widened-two-forms.md`.

## Security

- 0 critical and 0 high findings. The review listed 18 findings: 3 medium, 13 low, and 2 informational. The fix cycle closed each medium finding. See `security-report.md`.

## Execution evidence

- 18 of 18 acceptance criteria verified by running the real scripts. See `verification-report.md`.
- A real install of `langfuse` 3.39.2 loaded as a class. The package holds `LANGFUSE_BASEURL` and no `LANGFUSE_HOST`.
- `(cd src); echo x > a.txt` exits 2 in the hook. `cd src && echo x > a.txt` exits 0. A `case` pattern and a redirect after `)` no longer pass a command that the old hook blocked.
- Not verifiable here: a real `claude -p` run and a real trace in a Langfuse server. Both need the maintainer's keys and paid model calls. The chart reserves them for the human.

## Search evidence

- No report names a program as missing. `node`, `npm`, `git`, `docker`, and `claude` ran or answered `command -v`.

## Docs edit pass

- Changed docs: `docs/langfuse-local-install.md`, `docs/architecture-overview.md`, ADR-0372, ADR-0375, and the evaluation standard. 1 cycle. Final `prose-check.mjs` exit code 0.
- The install guide gained four security edits after the review: `umask 077`, the AI gateway port override, `read -rs` for the keys, and `npm ci --ignore-scripts`.

## Queue items

- `flaky-late-reply-wait` and `step-guard-evasion` are backlog entries 0000699 and 0000700.
- `gate-write-subshell-cd` is REQ-005. `langfuse-install-doc` is REQ-006 and `docs/langfuse-local-install.md`.
- `docs/langfuse-local-install.md` needs a how-to manifest. Step 31 adds doc manifests.

## Human stop

- The chart row for step 30 asks the human to set the Langfuse keys and approve the run. The criterion "one Langfuse trace per brief, tagged with skill, commit, and model" stays open until then.
