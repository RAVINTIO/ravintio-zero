# Security report - 0000640-codex-end-to-end-test

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The script copies the person's `auth.json` into a temp `CODEX_HOME` | `ravintio-zero/tests/e2e/codex-setup-e2e.sh`, the `cp` and `chmod 600` lines | Low | `umask 077` and `chmod 600` limit access. The script never prints the file, and the guard suite fails on a line that prints it. A trap removes the copy on exit, INT, and TERM. A `kill -9` leaves the copy in `/tmp/ravintio-codex-e2e`, so the README tells the person to delete that folder. Mitigated except for `kill -9`. |
| The workspace path is fixed and world-guessable | the `WORKDIR` default | Low | `mkdir` without `-p` fails if the path exists, so the script cannot adopt a folder an attacker planted. The script deletes only a folder it made. A symlink at the path makes `[ -e ]` true or `mkdir` fail, and the script stops. Mitigated. |
| The script runs `rm -rf` on the workspace | `cleanup` function | Low | It runs only when `CREATED=1`, which `mkdir` of that exact path sets. The path is never `/` or empty. Mitigated. |
| Model-run shell commands | `run_codex`, the merge prompt | Low | Codex runs in `workspace-write` with a stub `gh` first on `PATH`. The sandbox adds only the workspace folder. The prompt asks for one command. Not mitigated against a model that runs another command inside the sandbox, which the risk register accepts as R-002. |
| Trust bypass | whole script | None | The script never passes the bypass flag, and the guard suite fails if it does. |
| Trust record input | `--trust-record` | Low | The script copies the file as the temp config and never executes it. The person chooses the file. Mitigated. |
| Dependencies | whole feature | None | No library or service added. |

## Risk register cross-check

| Risk | Status in code |
|------|---------------|
| R-001 stale trust record | Mitigated. The script prints a `FAIL:` that names a stale record. |
| R-002 model runs another command | Accepted. The check reads the stub log and not the answer. |
| R-003 sign-in copy | Mitigated, except for `kill -9`. |
| R-004 cost | Accepted. At most 2 calls run, and a notice prints first. |
| R-005 style tests | Mitigated. The style suites pass. |

## Overall risk rating

Low. No critical or high finding.

## Top actions before production

1. Delete `/tmp/ravintio-codex-e2e` after a `kill -9` of a run.
2. Run the script once in the trusted and the untrusted state, which the human does at this gate.
