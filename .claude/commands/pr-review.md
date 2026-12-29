---
description: Review a pull request or diff without changing anything
argument-hint: "<PR number or diff>"
---

Review this PR or diff: $ARGUMENTS

This is read-only: do not edit files, check out branches, commit, or post comments.

1. Get the diff. For a PR number, use `gh pr view <number>` and `gh pr diff <number>`. For a branch or commit range, use `git diff`. If a diff was pasted, use it as is. If the argument is empty, ask what to review.
2. Use the **code-reviewer** agent to review it. Include the full diff in the prompt, as the agent cannot run commands. The local checkout may differ from the PR, so tell it to treat the diff as the source of truth.
3. Check each finding against the diff and drop any that do not hold up.
4. Output the findings grouped by severity: **blocker**, **should-fix**, **nitpick**. Give each a file, a line, and a concrete suggestion. If there are none, say so.
