#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <github-username-or-org> [branch]"
  exit 1
fi

OWNER="$1"
BRANCH="${2:-main}"
REPO_NAME="Master-Orchestrator"
REMOTE_URL="git@github.com:${OWNER}/${REPO_NAME}.git"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Error: not a git repository"
  exit 1
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE_URL"
else
  git remote add origin "$REMOTE_URL"
fi

git branch -M "$BRANCH"
git push -u origin "$BRANCH"

echo "Published to $REMOTE_URL"
