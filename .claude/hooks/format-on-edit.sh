#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): formats and lints an edited Python file.
# Never blocks: the edit has already happened, so it always exits 0.

file_path=$(jq -r '.tool_input.file_path // ""')

# Only existing .py files.
[[ "$file_path" == *.py && -f "$file_path" ]] || exit 0

# Prefer the project's virtualenv, if there is one.
PATH="${CLAUDE_PROJECT_DIR:-.}/.venv/bin:$PATH"

if ! command -v ruff >/dev/null; then
  echo "format-on-edit.sh: ruff not found, skipped $file_path" >&2
  exit 0
fi

# Fix first, then format, so the fixes are formatted too.
ruff check --fix --unfixable F401 "$file_path"
ruff format "$file_path"

exit 0
