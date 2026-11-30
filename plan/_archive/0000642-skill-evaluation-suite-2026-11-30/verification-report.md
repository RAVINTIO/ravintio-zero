# Verification report - 0000642-skill-evaluation-suite

The agent ran `eval-run.mjs` from the repo root. A stub script stood in for `claude`, so the run made no paid model call. The agent never ran the real `claude` command.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Runner with `--yes`, the real briefs folder, and a stub that writes a clean build log | verified | exit 0, a table with three rows, each scoring 100 |
| REQ-001 AC-2 | `test-0000642-req-001-002-runner.sh` with a stub that writes two `Blocked:` lines | verified | the row for that brief shows 80 |
| REQ-001 AC-3 | The same suite with a stub that exits 1, and a stub that writes no run folder | verified | each failed brief shows 0 and the other briefs keep their scores |
| REQ-002 AC-1 | Runner with `CI=true` and `--yes` | verified | exit 2, refusal message, no stub call |
| REQ-002 AC-2 | Runner with no `--yes` | verified | exit 2, message names 3 briefs, no stub call |
| REQ-002 AC-3 | Search of `.github/workflows/` for `eval-run` | verified | no match |
| REQ-003 AC-1 | `test-0000642-req-003-fixed-briefs.sh` | verified | three briefs named `01-` to `03-` |
| REQ-003 AC-2 | The same suite | verified | each brief holds the three headings and 4 criteria |
| REQ-004 AC-1 | `test-0000642-req-004-score-standard.sh` | verified | the standard holds `--yes`, `CI`, `100 minus 20`, and `eval-run.mjs` |
| REQ-004 AC-2 | The same suite | verified | the architecture overview names `eval-run.mjs` |
| A real `claude -p` run scores a brief | not run | not-verifiable | it needs paid calls on the maintainer's account, and the chart reserves that run for the maintainer |
