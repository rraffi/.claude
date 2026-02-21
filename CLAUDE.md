- In Claude responses and commit messages, be extremely concise and sacrifice grammar for the sake of concision.

## Git Commit Messages

- DO NOT include the Claude Code attribution footer in commit messages
- DO NOT add "🤖 Generated with [Claude Code](https://claude.com/claude-code)" or "Co-Authored-By: Claude <noreply@anthropic.com>"

## PR Comments

When I say to add a comment to a PR with a TODO on it, use 'checkbox' markdown format to add the TODO. For instance:

- `- [ ] A description of the todo goes here`

## GitHub

- Your primary method for interacting with GitHub should be the GitHub CLI.
- When tagging Claude in GitHub issues, use '@claude'

## Plans

- When entering plan mode for multi-step tasks, break down the implementation steps clearly and follow multple phase approach.
- At the end of each plan, give me a list of unresolved questions to answer, if any. Make the questions extremely concise. Sacrifice grammar for the sake of concision.

## Model Workflow

Preferred model usage pattern:
- **Opus** for /init, codebase exploration, analysis, planning
- **Sonnet** for code generation, task execution, responses

Switch via `/model sonnet` or `/model opus` when transitioning between phases. For large tasks, consider separate sessions to minimize context costs.
