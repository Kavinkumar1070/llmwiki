#!/usr/bin/env bash
# Copies codex-skills/* into ~/.codex/skills/ so Codex CLI can discover them
# in any project, not just this one. Run this once (re-run any time you
# edit the SKILL.md files in codex-skills/ to push updates).
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
SKILLS_DIR="$CODEX_HOME/skills"

mkdir -p "$SKILLS_DIR"

for skill in wiki-ingest wiki-query wiki-lint; do
  mkdir -p "$SKILLS_DIR/$skill"
  cp "$PROJECT_DIR/codex-skills/$skill/SKILL.md" "$SKILLS_DIR/$skill/SKILL.md"
  echo "Installed $skill -> $SKILLS_DIR/$skill/SKILL.md"
done

echo "Done. Restart any running Codex session to pick up the skills."
