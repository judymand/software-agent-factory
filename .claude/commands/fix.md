---
description: Reproduce a bug, write a failing test and fix the root cause
argument-hint: "<bug description>"
---

Fix this bug: $ARGUMENTS

Run these steps in order, giving each agent the context it needs from earlier steps:

1. Use the **debugger** agent to reproduce the bug only, without fixing it. If it cannot be reproduced, stop and ask the user for details.
2. Use the **test-writer** agent to write a test that fails because of the bug.
3. Use the **debugger** agent to fix the root cause. Give it the reproduction and the failing test.
4. Run `.venv/bin/pytest -q` (if the project has no `.venv`, activate your environment and use the bare `pytest -q`). If anything fails, return to step 3 with the output until it is green. If the same failure persists after 3 attempts, stop and report it.
5. Report the root cause, the fix, and the test that covers it.
