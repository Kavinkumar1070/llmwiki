#!/usr/bin/env bash
# Loads Azure OpenAI credentials from .env, wires them into Codex CLI's
# config.toml, and launches Codex. Run this instead of calling `codex` directly.
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$PROJECT_DIR/.env"

# ---------------------------------------------------------------------------
# 1. Load .env
# ---------------------------------------------------------------------------
if [ ! -f "$ENV_FILE" ]; then
  echo "No .env found at $ENV_FILE"
  echo "Copy .env.example to .env and fill in your Azure credentials first:"
  echo "  cp .env.example .env"
  exit 1
fi

set -a   # auto-export every variable defined below
source "$ENV_FILE"
set +a

: "${AZURE_OPENAI_BASE_URL:?Missing AZURE_OPENAI_BASE_URL in .env}"
: "${AZURE_OPENAI_DEPLOYMENT:?Missing AZURE_OPENAI_DEPLOYMENT in .env}"
: "${AZURE_OPENAI_API_KEY:?Missing AZURE_OPENAI_API_KEY in .env}"

# Strip any trailing slash so we don't end up with a double "//" below
AZURE_OPENAI_BASE_URL="${AZURE_OPENAI_BASE_URL%/}"

# ---------------------------------------------------------------------------
# 2. Write/refresh the Azure provider block in ~/.codex/config.toml
#    (idempotent: strips any previous auto-generated block, then re-adds it)
# ---------------------------------------------------------------------------
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
CONFIG_TOML="$CODEX_HOME/config.toml"
mkdir -p "$CODEX_HOME"
touch "$CONFIG_TOML"

MARKER_START="# >>> llm-wiki azure block (auto-generated, do not edit by hand) >>>"
MARKER_END="# <<< llm-wiki azure block <<<"

# Remove any previously generated block so re-running this script is safe
if grep -q "$MARKER_START" "$CONFIG_TOML" 2>/dev/null; then
  sed -i "/$MARKER_START/,/$MARKER_END/d" "$CONFIG_TOML"
fi

# Also strip any stray top-level keys from older/other setup scripts that
# would collide with the block we're about to write (TOML forbids duplicate
# top-level keys). Only touches lines OUTSIDE any [table] section.
sed -i '/^\[/,$ !{
  /^model[[:space:]]*=/d
  /^model_provider[[:space:]]*=/d
  /^model_reasoning_effort[[:space:]]*=/d
  /^sandbox_mode[[:space:]]*=/d
  /^approval_policy[[:space:]]*=/d
}' "$CONFIG_TOML"

cat >> "$CONFIG_TOML" <<EOF

$MARKER_START
model = "$AZURE_OPENAI_DEPLOYMENT"
model_provider = "azure"
model_reasoning_effort = "medium"
sandbox_mode = "workspace-write"
approval_policy = "on-request"

[model_providers.azure]
name = "Azure OpenAI"
base_url = "${AZURE_OPENAI_BASE_URL}/openai/v1"
env_key = "AZURE_OPENAI_API_KEY"
wire_api = "responses"
$MARKER_END
EOF

echo "Wrote Azure provider config to $CONFIG_TOML (deployment: $AZURE_OPENAI_DEPLOYMENT)"

# ---------------------------------------------------------------------------
# 3. Launch Codex with the key present in this shell's environment
# ---------------------------------------------------------------------------
cd "$PROJECT_DIR"
exec codex "$@"
