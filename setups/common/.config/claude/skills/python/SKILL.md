
---
name: python
description: Python coding conventions, design principles, tooling, and testing guidelines. Use when writing, reviewing, debugging, or refactoring Python code.
---

# Python Guidelines

## Core instructions
- PEP 8 compliance consistently emphasized
- Error handling via early returns and guard clauses
- Type hints mandatory

## Conventions

- Use single quotes for string literals unless double quotes improve readability.
- Prefer uv for Python tooling.
- Prefer type hints for public APIs.
- Prefer clear, maintainable code over clever code.

## Design

- Prefer pathlib over os.path.
- Prefer dataclasses for simple data containers.
- Avoid unnecessary dependencies.

## Testing

- Prefer reproducing bugs with a test before fixing them.
- Keep tests focused on one behaviour.
- Avoid mocking when a real implementation is simple.
