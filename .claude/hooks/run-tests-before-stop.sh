#!/usr/bin/env bash
# Stop hook: Claude may not finish while the tests fail.
# Exit 0 = may stop, exit 2 = keep working (stderr is shown to Claude).

# Without jq the hook input can't be read, so warn and let Claude stop.
if ! command -v jq >/dev/null; then
  echo "run-tests-before-stop.sh: tests were skipped because jq is missing." >&2
  exit 0
fi

# One-shot guard: if this hook already made Claude continue, let it stop now.
# Without this, a test that can't be fixed would cause an endless loop.
if [ "$(jq -r '.stop_hook_active // false')" = "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

# No tests yet: nothing to run. Skips virtualenvs, .git and .claude.
tests=$(find . \( -name .venv -o -name venv -o -name node_modules -o -name .git -o -name .claude \) -prune \
  -o -type f \( -name 'test_*.py' -o -name '*_test.py' \) -print)
[ -n "$tests" ] || exit 0

# Prefer the project's virtualenv, if there is one.
PATH="$PWD/.venv/bin:$PATH"

if ! command -v pytest >/dev/null; then
  echo "There are tests, but pytest is not installed, so they were not run. Install the dev dependencies or tell the user." >&2
  exit 2
fi

output=$(pytest -q 2>&1)
status=$?

# pytest exits with 5 when it collects no tests.
if [ "$status" -eq 0 ] || [ "$status" -eq 5 ]; then
  exit 0
fi

echo "pytest -q failed. Fix the failures, or explain to the user why they remain:" >&2
tail -n 50 <<<"$output" >&2
exit 2
