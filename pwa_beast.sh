#!/bin/bash
# Monitors the workdir and automatically injects PWA requirements if missing
WATCH_DIR="$HOME/MasterOrchestrator/workdir"
while true; do
  if [ -d "$WATCH_DIR" ] && [ ! -f "$WATCH_DIR/manifest.json" ]; then
    echo "📲 PWA Manifest missing. Beast Mode injecting assets..."
    claude --dangerously-skip-permissions -p "This project must be a PWA. Generate manifest.json and a basic Service Worker now. Do not ask for permission."
  fi
  sleep 60
done
