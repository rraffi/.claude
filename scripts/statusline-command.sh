#!/bin/bash
# Powerlevel10k-inspired statusline for Claude Code
# Mimics the lean prompt style with directory, git status, and prompt character

# Read JSON input from stdin
input=$(cat)

# Extract values from JSON
cwd=$(echo "$input" | jq -r '.workspace.current_dir')
model=$(echo "$input" | jq -r '.model.display_name')
output_style=$(echo "$input" | jq -r '.output_style.name')

# Calculate context percentage
current_usage=$(echo "$input" | jq '.context_window.current_usage')
context_size=$(echo "$input" | jq -r '.context_window.context_window_size')

if [ "$current_usage" != "null" ] && [ -n "$context_size" ]; then
    current_tokens=$(echo "$current_usage" | jq '.input_tokens + .cache_creation_input_tokens + .cache_read_input_tokens')
    context_pct=$(awk "BEGIN {printf \"%.0f\", ($current_tokens * 100 / $context_size)}")
else
    context_pct=""
fi

# Get repo name (directory name)
repo_name=$(basename "$cwd")

# Git branch information
git_branch=""
git_status=""
if git -C "$cwd" rev-parse --git-dir > /dev/null 2>&1; then
    git_branch=$(git -C "$cwd" --no-optional-locks branch --show-current 2>/dev/null)

    if [ -n "$git_branch" ]; then
        # Check for git status
        if ! git -C "$cwd" --no-optional-locks diff --quiet 2>/dev/null; then
            git_status="*"  # Modified files
        fi
        if ! git -C "$cwd" --no-optional-locks diff --cached --quiet 2>/dev/null; then
            git_status="${git_status}+"  # Staged files
        fi
    fi
fi

# Build the status line: "<repo_name> on <branch> | <model>"
# Repo name in lighter/brighter blue (appears darker on dark theme, like p10k)
output="$(printf '\033[38;5;81m')${repo_name}$(printf '\033[0m')"

# Add branch if available (in green like p10k)
if [ -n "$git_branch" ]; then
    output="${output} on $(printf '\033[38;5;76m')${git_branch}${git_status}$(printf '\033[0m')"
fi

# Add model (in yellow) with separator
if [ "$model" != "null" ] && [ -n "$model" ]; then
    output="${output} | $(printf '\033[33m')${model}$(printf '\033[0m')"
fi

# Add context percentage (in yellow)
if [ -n "$context_pct" ] && [ "$context_pct" != "null" ]; then
    output="${output} $(printf '\033[33m')[${context_pct}%]$(printf '\033[0m')"
fi

# Add output style if not default (in magenta)
if [ "$output_style" != "null" ] && [ "$output_style" != "default" ]; then
    output="${output} $(printf '\033[35m')[${output_style}]$(printf '\033[0m')"
fi

printf "%s" "$output"
