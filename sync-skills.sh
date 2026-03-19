#!/bin/bash
# Sync skills between Antigravity (.agent) and Claude Code (.claude)
cp -r .agent/skills/* .claude/skills/
cp -r .claude/skills/* .agent/skills/
echo "✓ Skills synced between .agent and .claude"
