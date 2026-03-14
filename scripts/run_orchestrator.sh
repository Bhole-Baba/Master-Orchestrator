#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! -d "$ROOT_DIR/.venv" ]]; then
  "$ROOT_DIR/scripts/bootstrap.sh"
fi

source "$ROOT_DIR/.venv/bin/activate"
cd "$ROOT_DIR"

exec python main.py
