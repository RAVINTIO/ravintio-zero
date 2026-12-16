#!/usr/bin/env bash
# Stub pack for the eval runner suites (0000903). The runner installs the pack in each brief clone,
# so a fixture repo needs a setup script and a skill.

# seed_eval_pack <repo> [skill...] writes and stages a stub setup.sh and each skill.
# The default skill is ravintio-orchestrator. The stub setup copies each skill and appends a line, as the real setup does.
seed_eval_pack() {
  local repo="$1" skill
  shift
  [ $# -gt 0 ] || set -- ravintio-orchestrator
  mkdir -p "$repo/ravintio-zero"
  cat > "$repo/ravintio-zero/setup.sh" <<'SETUP'
#!/usr/bin/env bash
for dir in ravintio-zero/skills/*/; do
  name="$(basename "$dir")"
  mkdir -p ".claude/skills/$name"
  cp "$dir/SKILL.md" ".claude/skills/$name/SKILL.md"
  echo "installed by the stub setup" >> ".claude/skills/$name/SKILL.md"
done
SETUP
  for skill in "$@"; do
    mkdir -p "$repo/ravintio-zero/skills/$skill"
    echo "# skill $skill" > "$repo/ravintio-zero/skills/$skill/SKILL.md"
  done
  echo ".claude/" >> "$repo/.gitignore"
  git -C "$repo" add ravintio-zero .gitignore
}
