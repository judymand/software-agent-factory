# software-agent-factory

A software agent factory: a harness for Claude Code. Copy this repo as the starting point for a new software project. It contains the Claude Code setup itself, not an app.

## What it contains

Only the skeleton for now: project instructions (`CLAUDE.md`), a GitHub MCP server config (`.mcp.json`), and empty `.claude/` folders. Agents, commands, and hooks come in later stages.

The default stack is Python 3.12, FastAPI, pytest, ruff, and mypy. The template does not include app code or a `pyproject.toml`; you add those in your own project.

## Prerequisites

- [Claude Code](https://claude.com/claude-code)
- A Claude Pro account
- A GitHub personal access token for the GitHub MCP server, set in the shell where you start Claude Code:

  ```sh
  export GITHUB_MCP_TOKEN=<your-token>
  ```

## Use it as a template

1. On GitHub, click **Use this template** and create your new repository.
2. Clone it:

   ```sh
   git clone https://github.com/<you>/<your-project>.git
   cd <your-project>
   ```

3. Adapt `CLAUDE.md` to your project: name, stack, commands, and rules.
4. Run `claude` in the project folder and approve the GitHub MCP server when asked.

> **Maintainers:** the **Use this template** button only appears after you turn on **Template repository** manually in the repo's GitHub **Settings**. Do not try to do it from code.

## Project structure

```
.
├── .claude/
│   ├── agents/      # empty until a later stage
│   ├── commands/    # empty until a later stage
│   ├── hooks/       # empty until a later stage
│   └── rules/       # empty until a later stage
├── .gitignore
├── .mcp.json        # GitHub MCP server
├── CLAUDE.md        # project instructions for Claude Code
├── LICENSE
└── README.md
```
