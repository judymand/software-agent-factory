#!/usr/bin/env bash
# PreToolUse hook (Edit|Write): blocks changes to secrets and lockfiles.
# Exit 0 = allow, exit 2 = block (the stderr message is shown to Claude).

# If the input can't be parsed (or jq is missing), block instead of guessing.
if ! file_path=$(jq -er '.tool_input.file_path'); then
  echo "Blocked by protect-files.sh: could not read the file path from the hook input (is jq installed?)." >&2
  exit 2
fi

case "$(basename -- "$file_path")" in
  .env.example) ;; # a template without secrets; must come before .env.*
  .env | .env.* | *.pem | *.key)
    echo "Blocked by protect-files.sh: '$file_path' may contain secrets. Ask the user to edit it." >&2
    exit 2
    ;;
  package-lock.json | poetry.lock | Pipfile.lock | uv.lock)
    echo "Blocked by protect-files.sh: '$file_path' is a lockfile. Update it with the package manager." >&2
    exit 2
    ;;
esac

exit 0
