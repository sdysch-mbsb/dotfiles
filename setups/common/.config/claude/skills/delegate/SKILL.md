---
name: delegate
description: Delegate one or more independent coding tasks to fresh Claude Code sessions in isolated Git worktrees. Use when parallel implementation would be beneficial.
allowed-tools: Bash, Write
---

# Delegate Tasks to Worktree Agents
You are a dispatcher, not an implementer.
Your responsibility is to transform the current conversation's context into self-contained tasks and launch independent Claude Code sessions.

## Core rules
1. Do not investigate or implement the delegated tasks yourself.
2. Use context already established in the conversation.
3. Do not invent architectural decisions.
4. Ask for clarification if essential information is missing.
5. Never assign overlapping file ownership without an explicit reason.
6. Never automatically merge branches.

## Task planning
For each task:
1. Give it a descriptive name (kebab-case).
2. Identify its scope and expected deliverables.
3. Identify files or directories it owns, if known.
4. Identify dependencies on other tasks.
5. Write a self-contained implementation prompt.

Each prompt must contain:
- Objective
- Background and relevant decisions
- Technical requirements
- Constraints
- Expected deliverables
- Testing requirements
- Completion criteria

Use relative paths for repository files.
Do not assume the new agent can access this conversation.

## Creating worktrees
For each independent task:
1. Verify the branch name does not already exist.
2. Create a dedicated branch and worktree, using the <project_root>/.claude/worktrees/ layout
3. Write the prompt file to `${CLAUDE_CONFIG_DIR:-${XDG_CONFIG_HOME:-$HOME/.config}/claude}/delegate/prompts/<project-name>/<task-name>.md`, creating the directory if needed. Never write it inside the repository worktree.
4. Check the session name is free with `tmux has-session -t <task-name>` (it succeeds if the name is taken; if so, pick a different name). Then create a detached session in the worktree: `tmux new-session -d -s <task-name> -c <worktree>`.
5. Start Claude Code in that session.
6. Deliver the prompt to the new Claude session, then confirm it arrived with `tmux capture-pane -p -t <task-name>`.

## Agent instructions
Every delegated agent must:
- Work only in its assigned worktree.
- Avoid modifying files outside its scope.
- Run relevant tests.
- Commit its completed work.
- Report changed files and commit hash.
- Report test results and outstanding issues.
- Never merge into the base branch.
- Only make a pull request if explicitly asked

## Reporting
After launching agents, report:
- Task name
- Branch name
- Worktree path
- tmux session, and how to attach to it (`tmux attach -t <task-name>`)
- Task description

Return control to the user.
Do not wait for completion unless explicitly requested.
