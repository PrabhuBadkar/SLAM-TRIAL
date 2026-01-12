#!/usr/bin/env bash
set -euo pipefail

# Determine project root (directory containing this script)
echo "###################################"
echo ""
echo " This is a environment setup script"
echo ""
echo "###################################"

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
cd "$PROJECT_ROOT"

# Ensure uv is installed
if ! command -v uv >/dev/null 2>&1; then
    echo "uv not found. Installing..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi

# Create virtual environment if it doesn't exist
if [ ! -d "${PROJECT_ROOT}/.venv" ]; then
    echo "Creating virtual environment with uv..."
    uv venv "$PROJECT_ROOT/.venv"
fi

# Activate virtual environment
# shellcheck disable=SC1091
source "$PROJECT_ROOT/.venv/bin/activate"

# Install dependencies
uv pip install -r requirements.txt

echo "Environment setup complete."
