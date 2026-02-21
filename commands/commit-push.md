---
allowed-tools: Bash(git add:*), Bash(git status:*), Bash(git commit:*), Bash(git push:*), Bash(git pull:*), Bash(git stash:*), Bash(git log:*), Bash(git diff:*), Bash(npm run:*), Bash(grep:*), Bash(HUSKY=0:*), Read
description: Create git commit and push to remote
---

## Context

- Current git status: !`git status`
- Current git diff (staged and unstaged changes): !`git diff HEAD`
- Current branch: !`git branch --show-current`
- Recent commits: !`git log --oneline -10`

## Your task

Based on the above changes:
1. Check if local branch is behind remote. If so, stash changes, pull with --ff-only, then stash pop before proceeding.
2. Check for CLAUDE.md in current or parent directories for pre-commit workflow requirements (lint, format, build)
3. If workflow requirements exist, run them before committing
4. Create a single git commit with an appropriate commit message
5. Push the commit to the remote repository

IMPORTANT: Do NOT include Claude Code attribution footer or Co-Authored-By in commit messages.
