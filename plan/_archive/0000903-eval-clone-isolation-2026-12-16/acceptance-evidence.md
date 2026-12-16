# Acceptance evidence - Eval clone isolation

## Checks

- Full suite on the final code: 685 feature suites and 19 regression suites passed, 0 failed.
- Baseline on f97b61d2: 684 and 19 passed, no inherited failure.
- Prose check, docs check, installed copy sync, and pack facts: clean.
- Self-corrections: 2. The real setup makes `plan/current/`, and a closed terminal left a brief running.

## Security

- No critical or high finding.
- Medium open: a process that starts a new session leaves its group.
- Medium accepted: the setup script of `--ref` runs outside the sandbox, at `ravintio-zero/scripts/eval-run.mjs`.

## Execution

- All 9 criteria verified. None is not-verifiable.
- No run called a model. No live run shows how a real `claude` applies the sandbox. Backlog entry 0000934 holds that.

## Docs edit pass

ADR-0414 wording fixed in 1 cycle, and `prose-check.mjs` exited 0.
