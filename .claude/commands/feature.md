---
description: Plan, implement, test and review a new feature
argument-hint: "<feature description>"
---

Build this feature: $ARGUMENTS

Run these steps in order, giving each agent the context it needs from earlier steps:

1. Use the **planner** agent to create a plan. Save the plan it returns to `docs/plans/<slug>.md`. If it has open questions that block the work, stop and ask the user.
2. Use the **implementer** agent to implement the plan. Give it the plan's path.
3. Use the **test-writer** agent to add or update tests for the new behaviour.
4. Run `.venv/bin/pytest -q`, `.venv/bin/ruff check .`, `.venv/bin/ruff format --check .` and `.venv/bin/mypy .`, one command at a time, and keep the real output. If the project has no `.venv`, activate your environment and use the bare commands (`pytest`, `ruff`, `mypy`).
5. Use the **code-reviewer** agent to review the changed files. Give it the list of files, the diff and the real output of the checks from step 4.
6. Report a short summary: plan path, files changed, test, lint, format and type-check results, and review findings. Before reporting, check each review finding against the code and check results, and drop any that do not hold up.

If tests fail after step 2, 3 or 4, use the **debugger** agent to fix the root cause in application code. Give it the failure output. Run `.venv/bin/pytest -q` again, then continue with the next step. If tests still fail after 3 debugger attempts, stop and report; do not run the reviewer. Never weaken a test to get it green.

If the debugger changed any code, rerun all the checks in step 4 before the review, so the reviewer gets current results.

If tests pass but ruff or mypy fail, continue to the reviewer and state the failure clearly in the summary.

Do not fix review findings without asking the user.
