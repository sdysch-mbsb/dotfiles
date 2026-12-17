
---
name: python
description: Python coding, review, debugging, and refactoring guidelines. Use for general Python implementation/style/testing; not for pandas-specific data manipulation or plotting.
---

# Python Guidelines

## Defaults
- Follow PEP 8 and match existing project style.
- Add type hints for public APIs and non-trivial internal functions; keep types concrete.
- Prefer small, explicit functions with early returns/guard clauses over nested branching.
- Handle errors at boundaries; do not add defensive code for impossible states.

## Conventions
- Use single quotes for strings unless double quotes improve readability.
- Prefer `pathlib.Path` over `os.path`.
- Prefer `dataclasses` for simple data containers; avoid heavy abstractions for one-off code.
- Keep dependencies minimal; use the standard library when practical.
- Avoid mutable default arguments and hidden global state.

## Tooling
- Prefer `uv` when the project uses it (`uv run`, `uv sync`, `uv add`).
- Before running checks, detect the project's tools (`pyproject.toml`, `uv.lock`, `requirements*.txt`, `tox.ini`, `Makefile`, `package` scripts).
- Run only relevant checks for touched code (e.g. `ruff`, `pytest`, `mypy`/`pyright`) using the project's configured command.

## Testing
- Reproduce bugs with a focused test before fixing when feasible.
- Keep tests behaviour-focused and name them for the scenario.
- Avoid mocking when a real/simple implementation is cheap.
- Cover happy path, edge cases, and failure modes that matter.
