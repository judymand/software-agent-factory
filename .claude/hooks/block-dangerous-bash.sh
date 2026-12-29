#!/usr/bin/env bash
# PreToolUse hook (Bash): blocks dangerous commands.
# Exit 0 = allow, exit 2 = block (the stderr message is shown to Claude).
#
# This is a safety net against common mistakes, not a security sandbox.
# It matches text, so it also blocks a command that only mentions e.g. "rm -rf".

block() {
  echo "Blocked by block-dangerous-bash.sh: $1" >&2
  exit 2
}

input=$(cat)

# If the input can't be parsed (or jq is missing), block instead of guessing.
command=$(jq -er '.tool_input.command' <<<"$input") ||
  block "could not read the command from the hook input (is jq installed?)."
agent=$(jq -r '.agent_type // ""' <<<"$input")

# Join lines, so a command split over several lines is still matched.
one_line=$(tr '\n' ' ' <<<"$command")

matches() {
  grep -Eq -- "$1" <<<"$one_line"
}

# Building blocks for the patterns below.
start='(^|[^[:alnum:]_.-])'        # start of a word
args='[[:space:]]+([^;&|]*[[:space:]])?' # optional arguments in the same command
end='([^[:alnum:]_.-]|$)'          # end of a word

# rm -rf, also as -fr, -Rf, -rfv ...
if matches "${start}rm${args}-[a-zA-Z]*([rR][a-zA-Z]*f|f[a-zA-Z]*[rR])"; then
  block "'rm -rf' is not allowed. Ask the user to run it."
fi

# The same with the flags apart: rm -r -f, rm --recursive --force ...
recursive='(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)'
force='(-[a-zA-Z]*f[a-zA-Z]*|--force)'
if matches "${start}rm${args}${recursive}${args}${force}" ||
  matches "${start}rm${args}${force}${args}${recursive}"; then
  block "recursive forced 'rm' is not allowed. Ask the user to run it."
fi

# git push --force, also as -f, --force-with-lease and +<branch>
if matches "${start}git${args}push${args}(--force|-f${end}|[\"']?\+)"; then
  block "force-push is not allowed. Ask the user to run it."
fi

# git clean with -f or --force, unless it is a dry run (-n, --dry-run). Each
# command is checked by itself, so a dry run does not excuse a later clean.
if tr ';&|' '\n' <<<"${command//$'\\\n'/ }" |
  grep -E -- "${start}git${args}clean${args}${force}" |
  grep -Evq -- "[[:space:]](-[a-zA-Z]*n[a-zA-Z]*|--dry-run)${end}"; then
  block "'git clean -f' is not allowed. Preview with 'git clean -n' and ask the user to run it."
fi

# git reset --hard
if matches "${start}git${args}reset${args}--hard"; then
  block "'git reset --hard' is not allowed. Ask the user to run it."
fi

# curl or wget piped to a shell
if matches "${start}(curl|wget)${end}.*\|[[:space:]]*(sudo[[:space:]]+)?([^[:space:]|]*/)?(ba|z)?sh${end}"; then
  block "piping a download into a shell is not allowed. Download it and review it first."
fi

# The test-writer agent may only run pytest, ruff or mypy (bare, via
# 'python -m' or from .venv/bin): one plain command, with no chaining, pipes,
# redirects or command substitution.
if [ "$agent" = "test-writer" ]; then
  check_only='^[[:space:]]*(python3?[[:space:]]+-m[[:space:]]+|\.venv/bin/)?(pytest|ruff|mypy)([[:space:]]|$)'
  if ! matches "$check_only" || [[ "$command" == *[\;\&\|\<\>\`\$]* || "$command" == *$'\n'* ]]; then
    block "test-writer may only run a single plain pytest, ruff or mypy command, e.g. '.venv/bin/pytest -q'."
  fi

  # No 'ruff format' or 'ruff check --fix': both rewrite files. Quotes and
  # backslashes are removed first, so that "format" or --f\ix still match.
  plain=$(tr -d "\"'\\\\" <<<"$command")
  ruff='^[[:space:]]*(python3?[[:space:]]+-m[[:space:]]+|\.venv/bin/)?ruff[[:space:]]+'
  options='((--(config|color)[[:space:]]+[^[:space:]]+|-[^[:space:]]+)[[:space:]]+)*' # before the subcommand
  if grep -Eq -- "${ruff}${options}format([[:space:]]|$)" <<<"$plain" ||
    grep -Eq -- "${ruff}(.*[[:space:]])?--fix(-only)?([[:space:]=]|$)" <<<"$plain"; then
    block "test-writer may not run 'ruff format' or 'ruff check --fix'. Use 'ruff check' without --fix; formatting is done by the format-on-edit hook."
  fi
fi

exit 0
