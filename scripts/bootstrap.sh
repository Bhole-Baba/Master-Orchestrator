#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_DIR="$ROOT_DIR/.venv"
PYTHON_BIN=""

cd "$ROOT_DIR"

if command -v python3.12 >/dev/null 2>&1; then
  PYTHON_BIN="python3.12"
elif command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
else
  echo "Error: python3 is not installed." >&2
  exit 1
fi

echo "Using Python: $PYTHON_BIN"

if [[ ! -d "$VENV_DIR" ]]; then
  "$PYTHON_BIN" -m venv "$VENV_DIR"
fi

source "$VENV_DIR/bin/activate"

python -m pip install --upgrade pip setuptools wheel
python -m pip install -r requirements.txt

if [[ ! -f "$ROOT_DIR/config/config.toml" ]]; then
  cp "$ROOT_DIR/config/config.example.toml" "$ROOT_DIR/config/config.toml"
fi

if [[ -f "$ROOT_DIR/config/mcp.example.json" && ! -f "$ROOT_DIR/config/mcp.json" ]]; then
  cp "$ROOT_DIR/config/mcp.example.json" "$ROOT_DIR/config/mcp.json"
fi

echo
echo "Bootstrap complete."
echo "Activate env: source .venv/bin/activate"
echo "Run app:      python main.py"
