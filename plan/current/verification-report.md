# Verification report - Eval clone isolation

**Feature:** 0000903-eval-clone-isolation

The agent ran `ravintio-zero/scripts/eval-run.mjs` on this repo and, through the suite `test-0000903-req-001-eval-clone-isolation.sh`, on fixture repos. No run called a model.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | real repo run with `--claude true`, then the clone inspected | verified | 3 briefs prepared in 13 seconds, `git status` empty, installed skill starts with the source |
| REQ-001 AC-2 | suite drives the runner on fixture repos | verified | notes `no pack setup` and `pack setup failed`, no command started |
| REQ-001 AC-3 | real repo run with `--skill nope` | verified | note `skill not installed from ref` |
| REQ-002 AC-1 | suite drives the runner with a command that leaves a process | verified | the process no longer ran |
| REQ-002 AC-2 | suite drives the runner with `--timeout 3` | verified | note `timed out`, child stopped |
| REQ-002 AC-3 | suite sends `SIGTERM` and `SIGHUP` to the runner | verified | exit 1, command stopped |
| REQ-003 AC-1 | suite command and setup record their variables | verified | no unlisted variable in either |
| REQ-003 AC-2 | suite run with `--pass-env` | verified | the named variable only |
| REQ-003 AC-3 | real run with `--pass-env GH_TOKEN` | verified | exit 2 with the reason |

NFR-001: preparation of a clone took under 5 seconds. NFR-002: no unlisted variable reached a child.
