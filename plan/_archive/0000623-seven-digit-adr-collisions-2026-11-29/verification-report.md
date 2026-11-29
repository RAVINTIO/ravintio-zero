# Verification Report - 0000623-seven-digit-adr-collisions

Target type: Node module. The agent ran `renumberCollisions` from `ravintio-zero/scripts/id-collisions.mjs` against throwaway git repos in a scratch folder. Each repo merged two branches that added the same ADR number. The suite removes each repo on exit.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| AC-1 Seven-digit collision | Built a world with `0000003` on both branches and a counter of `0000004`, then ran the module | verified | The module reported `adr 0000003 -> 0000004`. The file, heading, link, and counter held `0000004` and `0000005`. The title held `ADR 4` and, in a padded world, `ADR 0000004` |
| AC-2 Width kept | Ran worlds with no counter file, with a six-digit id, and with a mixed tree | verified | The new ids held seven, six, and seven digits. The no-counter world wrote `0000005` |
| AC-3 Four digits unchanged | Ran `test-0000485-req-001-id-collisions.sh` and `test-0000464-req-001-002-queue-branches.sh` in both trees | verified | 30 of 30 and 15 of 15 passed |
| Docs state the widths | Read the edited standard and overview in both trees | verified | `sync-installed.mjs --check` exits 0 |
