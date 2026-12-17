---
name: git
description: Git conventions for commits, branches, and history hygiene. Use when drafting commit messages, planning branches, or reviewing git workflow; follow user safety instructions before any git action.
---

# Git Workflow Best Practices

## Safety and Consent
- Never commit, push, merge, rebase-push, or open a PR unless the user explicitly asks.
- Ask before destructive/irreversible or externally visible git actions (force push, reset --hard, history rewrite, tag/release push). Show the exact command and wait for approval.
- Never use `git add .` or `git add -A`; stage specific files by name.
- Do not skip hooks, amend unless explicitly requested, or change git config unless explicitly requested.

## Core Principles
- Write clear, atomic commits that address single logical changes.
- Follow Conventional Commits for commit messages.
- Use feature branches for non-trivial work; keep them short-lived and synced.
- Do not commit directly to main/master unless the user explicitly asks.

## Conventional Commits Format

Use the following format for all commit messages:

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Commit Types

- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation only changes
- `style`: Changes that do not affect the meaning of the code (white-space, formatting)
- `refactor`: A code change that neither fixes a bug nor adds a feature
- `perf`: A code change that improves performance
- `test`: Adding missing tests or correcting existing tests
- `build`: Changes that affect the build system or external dependencies
- `ci`: Changes to CI configuration files and scripts
- `chore`: Other changes that don't modify src or test files
- `revert`: Reverts a previous commit

### Commit Message Guidelines

- Use lowercase letters in the entire body of the commit message
- Keep the commit message title under 60 characters
- Use imperative mood: "Add feature" not "Added feature"
- Explain the *why* behind the change, not just *what* was changed
- Reference related issues or tickets in the footer

## Branching Strategy

### Branch Naming Conventions

Use descriptive, kebab-case branch names with prefixes:

- `feature/` - New features (e.g., `feature/user-authentication`)
- `bugfix/` - Bug fixes (e.g., `bugfix/login-redirect-loop`)
- `hotfix/` - Urgent production fixes (e.g., `hotfix/security-patch`)
- `release/` - Release preparation (e.g., `release/v2.1.0`)
- `docs/` - Documentation updates (e.g., `docs/api-reference`)
- `refactor/` - Code refactoring (e.g., `refactor/database-layer`)

### Workflow Guidelines
1. **Create/switch branch (when requested)**
   ```bash
   git switch main
   git pull --ff-only origin main
   git switch -c feature/new-feature
   ```

2. **Inspect before committing (when commit is requested)**
   ```bash
   git status
   git diff
   git log --oneline -10
   ```
   Stage only intended files by name.

3. **Keep branches up to date**
   - Prefer `git fetch origin` and `git rebase origin/main` for local sync.
   - Ask before force-pushing a rebased branch; never force-push protected/shared branches without explicit approval.

4. **Before merge/PR (only when requested)**
   - Ensure relevant tests/checks pass.
   - Confirm the full diff and commit list to be merged.
   - Resolve conflicts deliberately; do not rewrite others' history without approval.

5. **Cleanup (only when requested)**
   ```bash
   git branch -d feature/new-feature
   git push origin --delete feature/new-feature
   ```

## Security Best Practices

- Never commit sensitive data (passwords, API keys, tokens)
- Never use git add . or git add -A, specify files directly by name
- Use `.gitignore` to exclude sensitive files
- Review diffs before committing
- Use signed commits for verified authorship
