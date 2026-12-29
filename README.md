# software-agent-factory

A software agent factory: a harness for Claude Code. Copy this repo as the starting point for a new software project. It contains the Claude Code setup itself, not an app.

## What it contains

- Project instructions (`CLAUDE.md`) and a GitHub MCP server config (`.mcp.json`).
- 5 agents: `planner`, `implementer`, `test-writer`, `code-reviewer` and `debugger`.
- 3 commands: `/feature`, `/fix` and `/pr-review`.
- `.claude/settings.json`: the default model, permission rules and hook setup.
- 4 hooks: block dangerous shell commands, protect secrets and lockfiles, format edited Python files, and run the tests before Claude stops.
- An API rule (`.claude/rules/api.md`) for files under `src/api/`.

The default stack is Python 3.12, FastAPI, pytest, ruff, and mypy. The template includes a minimal example `pyproject.toml` to rename for your project. It does not include app code.

## Prerequisites

- [Claude Code](https://claude.com/claude-code)
- A Claude Pro account
- [jq](https://jqlang.org/), which the hooks use to read their input. Without it the blocking hooks refuse every Bash, Edit and Write call.
- Python 3.12 or newer.
- `ruff`, `pytest` and `mypy`, installed in your project's `.venv` (step 4 below) or available on `PATH`. The hooks look in `.venv` first.
- Optional: [`gh`](https://cli.github.com/), signed in. Only needed for `/pr-review` with a PR number.
- Optional: a GitHub personal access token for the GitHub MCP server. Without it that server fails to connect, so Claude Code has no GitHub MCP tools. Set it in the shell where you start Claude Code:

  ```sh
  export GITHUB_MCP_TOKEN=<your-token>
  ```

  An `export` lasts only for that terminal. Run it in each new terminal, or add the line to `~/.zshrc`.

- If you installed the Claude Code CLI, `~/.local/bin` must be on your `PATH`. Add this line to `~/.zshrc`:

  ```sh
  export PATH="$HOME/.local/bin:$PATH"
  ```

## Use it as a template

1. On GitHub, click **Use this template** and create your new repository.
2. Clone it:

   ```sh
   git clone https://github.com/<you>/<your-project>.git
   cd <your-project>
   ```

3. Adapt `CLAUDE.md` to your project (name, stack, commands, and rules) and rename the project in `pyproject.toml`.
4. Set up the virtualenv (use `python3` if `python3.12` is not available):

   ```sh
   python3.12 -m venv .venv
   .venv/bin/pip install -e ".[dev]"
   ```

5. Run `claude` in the project folder. When it asks whether you trust the folder, accept; otherwise the allow rules in `.claude/settings.json` are ignored. Then approve the GitHub MCP server when asked.

> **Maintainers:** the **Use this template** button only appears after you turn on **Template repository** manually in the repo's GitHub **Settings**. Do not try to do it from code.

## Known limitations

- The dangerous-command hook matches text, so it also blocks harmless commands that only mention `rm -rf`.
- The hooks are a safety net against common mistakes, not a security sandbox.

## Project structure

```
.
├── .claude/
│   ├── agents/      # 5 subagents
│   ├── commands/    # /feature, /fix, /pr-review
│   ├── hooks/       # 4 hook scripts
│   ├── rules/       # api.md
│   └── settings.json
├── .gitignore
├── .mcp.json        # GitHub MCP server
├── CLAUDE.md        # project instructions for Claude Code
├── LICENSE
├── README.md
└── pyproject.toml   # minimal example, rename for your project
```
