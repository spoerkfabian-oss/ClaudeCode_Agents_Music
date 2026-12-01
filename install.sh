#!/bin/bash
# Copies the agents and skills into ~/.claude (all projects on this computer) or into
# another repository's .claude folder: ./install.sh [path/to/repo]
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dest="${1:-$HOME}/.claude"
mkdir -p "$dest/agents/music" "$dest/skills"
cp "$src"/agents/*.md "$dest/agents/music/"
cp -r "$src"/skills/* "$dest/skills/"
cp "$src/music-basics.md" "$dest/"
echo "Installed into $dest"
