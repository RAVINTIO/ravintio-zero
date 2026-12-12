# Doc manifests

Each file under `docs/` has one manifest in this folder. The manifest fixes the scope and rules of the doc.
Read the manifest before you edit a doc. `manifest.schema.json` describes each field.
A manifest with `mode: starter` reports breaches as warnings. Rewrite the doc, then remove that key.
Set `limits.paragraph_words` to fail a paragraph or list item over that many words. No key means no limit.
A manifest with an empty `update_when` states why in `no_trigger_reason`. A manifest with a glob holds no reason.

## Docs

- `docs/about.md`
- `docs/adr/`
- `docs/architecture-overview.md`
- `docs/component-registry.md`
- `docs/decisions-index.md`
- `docs/dependency-graph.md`
- `docs/how-zero-works.md`
- `docs/langfuse-local-install.md`
