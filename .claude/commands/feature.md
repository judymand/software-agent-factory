---
description: Plan, implement, test and review a new feature
argument-hint: "<feature description>"
---

Build this feature: $ARGUMENTS

Run these steps in order, giving each agent the context it needs from earlier steps:

1. Use the **planner** agent to create a plan. Save the plan it returns to `docs/plans/<slug>.md`. If it has open questions that block the work, stop and ask the user.
2. Use the **implementer** agent to implement the plan. Give it the plan's path.
3. Use the **test-writer** agent to add or update tests for the new behaviour.
4. Use the **code-reviewer** agent to review the changed files. Give it the list of files and the diff.
5. Run `.venv/bin/pytest -q`, `.venv/bin/ruff check .`, `.venv/bin/ruff format --check .` and `.venv/bin/mypy .`, one command at a time, and report a short summary: plan path, files changed, test, lint, format and type-check results, and review findings. If the project has no `.venv`, activate your environment and use the bare commands (`pytest`, `ruff`, `mypy`).

If tests fail after step 2, 3 or 5, use the **debugger** agent to fix the root cause in application code. Give it the failure output. Run `.venv/bin/pytest -q` again, then continue with the next step. If the same failure persists after 3 attempts, stop and report it. Never weaken a test to get it green.

Do not fix review findings without asking the user.
