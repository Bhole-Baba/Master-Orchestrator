#!/bin/bash
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
NEW_DIR="$HOME/MasterOrchestrator/projects/project_$TIMESTAMP"
mkdir -p "$NEW_DIR"
rm -f "$HOME/MasterOrchestrator/workdir"
ln -s "$NEW_DIR" "$HOME/MasterOrchestrator/workdir"
echo "📂 Project Isolated: $NEW_DIR"
