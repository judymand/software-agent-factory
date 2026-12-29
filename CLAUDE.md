# software-agent-factory template

A starting point for new software projects built with Claude Code.

## Stack

Python 3.12, FastAPI

## Commands

- Install deps: `pip install -e ".[dev]"` (needs a `pyproject.toml` with a `dev` extra)
- Test: `pytest -q`
- Lint: `ruff check .`
- Format check: `ruff format --check .`
- Type-check: `mypy .`

## Rules

- Always run the tests before finishing a task.
- Never commit `.env` or secrets.
- Never run destructive commands (`rm -rf`, force-push, hard reset) without asking.
- Keep changes small and focused.
- Follow the existing code style in the repo.
