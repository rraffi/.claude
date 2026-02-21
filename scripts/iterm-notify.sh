#!/bin/bash
# Claude Code notification — tmux-safe via macOS Notification Center
MESSAGE="${1:-Claude Code task completed}"
osascript -e "display notification \"${MESSAGE}\" with title \"Claude Code\""
