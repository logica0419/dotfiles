#!/usr/bin/env bash
# preToolUse hook: skill-compliant check for git commit/push and gh pr create/merge
# - extracts command from preToolUse stdin JSON (toolArgs.command / tool_input.command)
# - bash + jq only, no extra dependencies
# - always exit 0; deny via permissionDecision JSON
# - no modifiedArgs

INPUT=$(cat)

# Extract command from either camelCase (toolArgs.command) or PascalCase (tool_input.command).
# Fall back to empty string on invalid JSON or missing field.
CMD=$(printf '%s' "$INPUT" | jq -r '
  .toolArgs.command // .toolArgs.Command //
  .tool_input.command // .tool_input.Command //
  empty
' 2>/dev/null)

# jq returns "null" as string when value is null; treat as empty
if [[ $CMD == "null" ]]; then
  CMD=""
fi

# Allow when no command to check
if [[ -z $CMD ]]; then
  printf '{}'
  exit 0
fi

# Helpers

deny() {
  local reason="$1"
  jq -n --arg reason "$reason" '{"permissionDecision":"deny","permissionDecisionReason":$reason}'
  exit 0
}

allow() {
  printf '{}'
  exit 0
}

# Strip quoted strings to avoid matching text inside arguments (e.g. git log --grep='git commit')
CMD_STRIPPED=$(printf '%s' "$CMD" | sed -E 's/"[^"]*"//g; s/'\''[^'\'']*'\''//g')

has_short_flag() {
  local flag="$1"
  grep -Eq -- "(^|[[:space:]])-[A-Za-z]*${flag}[A-Za-z]*([[:space:]]|$)" <<< "$CMD_STRIPPED"
}

has_long_flag() {
  local flag="$1"
  grep -Eq -- "[[:space:]]--${flag}([[:space:]]|=|$)" <<< "$CMD_STRIPPED"
}

contains() {
  local pattern="$1"
  grep -Eq -- "$pattern" <<< "$CMD_STRIPPED"
}

contains_stripped() {
  local pattern="$1"
  grep -Eq -- "$pattern" <<< "$CMD_STRIPPED"
}
if contains_stripped 'gh[[:space:]]+pr[[:space:]]+create'; then
  if ! contains '--base'; then
    deny 'Blocked: gh pr create missing --base. Required: gh pr create --base main --head <branch> --title ... --body ... via git-commit-and-pr skill.'
  fi
  if ! contains '--head'; then
    deny 'Blocked: gh pr create missing --head. Required: gh pr create --base main --head <branch> --title ... --body ... via git-commit-and-pr skill.'
  fi
  allow
fi

if contains_stripped 'gh[[:space:]]+pr[[:space:]]+merge'; then
  if contains '--squash'; then
    deny 'Blocked: gh pr merge --squash is not allowed. Only --auto --merge is allowed via git-commit-and-pr skill.'
  fi
  if contains '--auto' && contains '--merge'; then
    allow
  fi
  deny 'Blocked: gh pr merge only allowed as gh pr merge <n> --auto --merge via git-commit-and-pr skill.'
fi

# --- git commit: require -s/-S, deny -a/--all ---
if contains 'git[[:space:]]+commit'; then
  if has_short_flag "a" || has_long_flag "all"; then
    deny 'Blocked: git commit with -a/--all (implicit staging / Smart Commit) is not allowed. Stage explicitly with git add and commit without -a. Required: git commit -s -S -m "..." via git-commit-and-pr skill.'
  fi
  if ! has_short_flag "s" && ! has_long_flag "signoff"; then
    deny 'Blocked: git commit missing -s/--signoff. Required: git commit -s -S -m "..." (VS Code git.alwaysSignOff). Use git-commit-and-pr skill.'
  fi
  if ! has_short_flag "S" && ! has_long_flag "gpg-sign"; then
    deny 'Blocked: git commit missing -S/--gpg-sign. Required: git commit -s -S -m "..." (commit.gpgsign=true, gpg.format=ssh). Use git-commit-and-pr skill.'
  fi
  allow
fi

# --- git push: only allow `git push -u origin <branch>`, deny --force ---
if contains 'git[[:space:]]+push'; then
  if contains '--force'; then
    deny 'Blocked: git push with --force is not allowed. Only git push -u origin <branch> is allowed via git-commit-and-pr skill on explicit request.'
  fi
  if contains 'git[[:space:]]+push[[:space:]]+-u[[:space:]]+origin[[:space:]]+[A-Za-z0-9._/-]+'; then
    allow
  fi
  deny 'Blocked: git push only allowed as git push -u origin <branch> via git-commit-and-pr skill on explicit request.'
fi


# Default allow
allow
