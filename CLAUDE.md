# software-agent-factory template

A starting point for new software projects built with Claude Code.

## Stack

Python 3.12, FastAPI

## Commands

- Set up the venv and install deps (use `python3` if `python3.12` is not available):

  ```sh
  python3.12 -m venv .venv
  .venv/bin/pip install -e ".[dev]"
  ```

- Test: `.venv/bin/pytest -q`
- Lint: `.venv/bin/ruff check .`
- Format check: `.venv/bin/ruff format --check .`
- Type-check: `.venv/bin/mypy .`
- Run locally: `.venv/bin/uvicorn api.main:app --app-dir src --reload` (once src/api/main.py exists)

If the project has no `.venv`, activate your environment and use the bare commands (`pytest`, `ruff`, `mypy`).

## Rules

- Always run the tests before finishing a task.
- Never commit `.env` or secrets.
- Never run destructive commands (`rm -rf`, force-push, hard reset) without asking.
- Keep changes small and focused.
- Follow the existing code style in the repo.
