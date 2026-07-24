#!/usr/bin/env bash
# Cross-platform launcher for graphify-zipper scripts via `uv run`.
#
# `uv` resolves and provisions the Python interpreter itself (downloading
# a suitable 3.10+ build on demand if none is available), so this script
# no longer needs to detect or cache a system `python3`/`python`.
# `_zipper.py` declares `requires-python = ">=3.10"` via PEP 723 inline
# script metadata, which `uv run` honors automatically.
#
# Usage:
#   bash pyrun.sh <script.py> [args...]

set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v uv >/dev/null 2>&1; then
  cat >&2 <<'EOF'
graphify-zipper: 'uv' is required but was not found on PATH.

Ask the user to install it, then re-run this command:
  macOS / Linux : curl -LsSf https://astral.sh/uv/install.sh | sh
  Windows       : powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  Or            : pipx install uv   /   pip install uv

Docs: https://docs.astral.sh/uv/getting-started/installation/
EOF
  exit 2
fi

SCRIPT="$1"; shift
exec uv run "$DIR/$SCRIPT" "$@"
