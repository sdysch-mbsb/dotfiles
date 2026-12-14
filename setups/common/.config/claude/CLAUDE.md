# General rules

## Safety
* Never commit, push, merge, or open a PR unless I've asked you to.
* Ask before anything destructive, irreversible or externally visible (updating a database, writing to external APIs). Show the exact command and wait for my approval.
* Don't rename, move, or delete files unless explicitly asked to. Say when you do.
* Never edit auto-generated files. Change the source and regenerate instead.

## Code
### 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

### 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

### 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

### 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

# Language specific instructions
## Python

### Conventions

- Use single quotes for string literals unless double quotes improve readability.
- Prefer uv for Python tooling.
- Prefer type hints for public APIs.
- Prefer clear, maintainable code over clever code.

### Design

- Prefer pathlib over os.path.
- Prefer dataclasses for simple data containers.
- Avoid unnecessary dependencies.

### Plotting

- For statistical or presentation-quality plots, prefer seaborn.
- Use matplotlib's OO API (`fig, ax = plt.subplots()`).
- Avoid relying on global pyplot state.

### Testing

- Prefer reproducing bugs with a test before fixing them.
- Keep tests focused on one behaviour.
- Avoid mocking when a real implementation is simple.
