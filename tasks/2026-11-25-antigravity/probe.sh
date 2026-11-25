#!/usr/bin/env bash
# Inspect configuration with agy. No model runs, and no real settings change.
set -euo pipefail

TASK="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
cp -R "$TASK/snapshot" "$scratch/house"
cp "$TASK/inputs/probe.md" "$scratch/house/user/agents/probe-reviewer.md"
mkdir -p "$scratch/home" "$scratch/workspace" "$scratch/plugin/.antigravity-plugin"

agy --version
HOME="$scratch/home" bash "$scratch/house/install" --harness antigravity
cat >"$scratch/plugin/.antigravity-plugin/plugin.json" <<'EOF'
{
  "name": "agent-house-probe",
  "version": "0.0.0",
  "description": "Isolated validation of agent-house skills and agents."
}
EOF
cp -R "$scratch/house/user/skills" "$scratch/plugin/skills"
cp -R "$scratch/home/.gemini/config/agents" "$scratch/plugin/agents"
HOME="$scratch/home" agy plugin validate "$scratch/plugin" --strict --json

# agy agent lists main agents only. Make this temporary copy selectable to
# check discovery. The installed generated file stays a subagent only.
sed 's/mainAgent: false/mainAgent: true/' \
    "$scratch/home/.gemini/config/agents/probe-reviewer.md" >"$scratch/selectable.md"
mv "$scratch/selectable.md" "$scratch/home/.gemini/config/agents/probe-reviewer.md"
cd "$scratch/workspace"
HOME="$scratch/home" agy agent
