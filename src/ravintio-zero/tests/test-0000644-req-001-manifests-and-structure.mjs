// 0000644 req-001 (manifests and structure) and req-005 AC-1 and AC-2 (init).
import { rmSync } from "node:fs";
import { join } from "node:path";
import { ok, put, repo, bare, check, manifest, finish } from "./helpers/docs-fixture.mjs";

console.log("\n=== REQ-001: manifests and structure check ===");
const good = { text: "# Title\n\n## Alpha\n\nThe tool reads files.\n\n## Beta\n\n- One item.\n- Two items.\n" };
let root = repo({ "docs/a.md": good });
let r = check(root, "check");
ok(r.code === 0, "a doc that matches its manifest passes", r.out);

put(root, "docs/b.md", "# B\n");
r = check(root, "check");
ok(r.code === 1 && r.out.includes("docs/manifest/b.md.yml"), "AC-1 a doc with no manifest fails and names it", r.out);

r = check(repo({ "docs/a.md": { text: "# T\n\n## Gamma\n\nText.\n" } }), "check");
ok(r.code === 1 && r.out.includes("heading-not-listed") && r.out.includes("Gamma"), "AC-2 an unlisted heading fails", r.out);

r = check(repo({ "docs/a.md": { text: "# T\n\n## Beta\n\nText.\n\n## Alpha\n\nText.\n" } }), "check");
ok(r.code === 1 && r.out.includes("heading-order"), "headings out of order fail", r.out);

r = check(repo({ "docs/a.md": { text: "# T\n\none two three four five six.\n", words: 5 } }), "check");
ok(r.code === 1 && r.out.includes("words-over-limit"), "the word limit fails", r.out);

r = check(repo({ "docs/a.md": { text: "# T\n\n- a\n- b\n- c\n", items: 2 } }), "check");
ok(r.code === 1 && r.out.includes("list-over-limit"), "the list item limit fails", r.out);

root = repo({ "docs/a.md": good });
put(root, "docs/manifest/a.md.yml", "doc: docs/a.md\ntype: poem\n");
r = check(root, "check");
ok(r.code === 1 && r.out.includes("invalid-manifest"), "an invalid manifest fails", r.out);

root = repo({ "docs/a.md": good });
rmSync(join(root, "docs/a.md"));
r = check(root, "check");
ok(r.code === 1 && r.out.includes("manifest-without-doc"), "a manifest with no doc fails", r.out);

root = repo({ "docs/a.md": good });
put(root, "docs/manifest/README.md", "# Manifests\n");
r = check(root, "check");
ok(r.code === 1 && r.out.includes("readme-missing-doc"), "a doc that the README does not list fails", r.out);

root = repo();
put(root, "docs/adr/0001-x.md", "# X\n\nThis was changed on 2026-01-01.\n");
put(root, "docs/manifest/adr.yml", manifest("docs/adr/", { type: "decision record", sections: [] }));
put(root, "docs/manifest/README.md", "# Manifests\n\n- `docs/adr/`\n");
r = check(root, "check");
ok(r.code === 0, "one decision record manifest governs every ADR with no content rules", r.out);

r = check(repo(), "check");
ok(r.code === 0 && r.out.includes("docs-check: ok (0 files)"), "AC-3 an empty docs folder passes", r.out);

root = bare();
put(root, "docs/a.md", "# A\n");
r = check(root, "check");
ok(r.code === 0 && r.out.includes("not enabled"), "a repo with no schema is not enabled", r.out);

console.log("\n=== REQ-005: init ===");
root = bare();
put(root, "docs/a.md", "# A\n\n## One\n\nThis was previously changed on 2026-01-01.\n");
put(root, "docs/guide/b.md", "# B\n");
put(root, "docs/adr/0001-x.md", "# X\n");
r = check(root, "init");
ok(r.code === 0, "init runs", r.out);
r = check(root, "check");
ok(r.code === 0 && r.out.includes("warning"), "AC-1 req-005 starter docs only warn", r.out);
put(root, "docs/manifest/a.md.yml", manifest("docs/a.md", { sections: ["One"] }));
r = check(root, "init");
ok(r.code === 0 && r.out.includes("0 manifest"), "AC-2 req-005 a second init writes no manifest", r.out);
r = check(root, "check");
ok(r.code === 1, "the owner's strict manifest stays after the second init", r.out);

root = bare();
r = check(root, "init");
ok(r.code === 0 && check(root, "check").code === 0, "init in a repo with no docs passes the check", r.out);
finish();
