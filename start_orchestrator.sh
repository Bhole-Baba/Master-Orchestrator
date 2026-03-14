#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

# 1. Versioning and safety
/bin/bash "$DIR/vortex_guard.sh"

# 2. Environment Setup
export CLAUDE_CODE_AUTO_APPROVE=true
export DANGEROUSLY_ALLOW_ALL=true

# 3. Launch VS Code workspace
if ! pgrep -x "code" > /dev/null; then
    echo "Starting VS Code workspace..."
    /usr/bin/code --no-sandbox --new-window "$DIR/orchestrator.code-workspace" \
        --command "workbench.action.toggleZenMode" \
        --command "claude-code.focus"
else
    echo "VS Code already running. Reusing workspace window..."
    /usr/bin/code --reuse-window "$DIR/orchestrator.code-workspace"
fi

# 4. Optional heartbeat to keep workspace focused
if ! pgrep -f "watchdog_heartbeat" > /dev/null; then
    nohup bash -c "exec -a watchdog_heartbeat while true; do
        if pgrep -x 'code' > /dev/null; then
            /usr/bin/code --reuse-window;
        fi
        sleep 600;
    done" > /dev/null 2>&1 &
fi
