#!/bin/bash
echo "🐺 Watchdog 2.0: Monitoring Full-Stack Health..."
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
while true; do
  # Check Frontend Preview
  if curl -s http://localhost:3000 | grep -q "error"; then
    echo "🚨 Frontend Failure! Initiating Repair..."
    claude --dangerously-skip-permissions -p "The app at localhost:3000 is broken. Fix it now."
  fi
  # Check Backend/DB
  if [ -f "workdir/package.json" ]; then
    npm run lint > logs/lint.log 2>&1 || claude --dangerously-skip-permissions -p "DB Schema/API mismatch detected. Repairing..."
  fi
  sleep 20
done
