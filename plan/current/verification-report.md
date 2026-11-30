# Verification report - 0000657-retrospective-in-every-step

The agent ran each script in a scratch folder and read each text rule from the pack files.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1, AC-2 | `test-0000657-req-001-ship-retro.sh` reads rule `rm-ship-retro` | verified | the rule names the initiative step, the `Blocked:` stop, `plan/retrospectives/`, and `Retrospective: none ({reason})` |
| REQ-002 AC-1 | `initiative-retro-check.mjs` on a fixture with one record for two steps | verified | exit 1, output names the second step only |
| REQ-002 AC-2 | The same script with a record for each step | verified | exit 0, output lists no step |
| REQ-002 AC-3 | Rule `rm-delivery-steps` | verified | the rule names `initiative-retro-check.mjs` and keeps `never block` |
| REQ-002 live run | The script on `plan/current-initiative/initiative.md` | verified | exit 1, lists steps 34 to 37, which have no record yet |
| REQ-003 AC-1 | `initiative-ready.mjs --pr 42` in a scratch control folder | verified | exit 0, prints `I-D Advance: Ready: PR #42`, the file holds `42` |
| REQ-003 AC-2 | The same command with a preload that blanks the read of `ready` | verified | exit 1, stderr says the file does not read back, no `Ready:` line |
| REQ-003 AC-3 | `--pr 7` with a symlinked control folder | verified | exit 1, stderr says the folder is refused |
| REQ-004 AC-1, AC-2 | `test-0000657-req-004-ready-text.sh` reads rules `rm-ship-initiative-ready`, `rm-advance-ready`, and `rm-advance-ready-line` | verified | each rule holds `last action`, `read-back`, and `Blocked:`, and the Ready line stays |
