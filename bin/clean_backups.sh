#!/usr/bin/env bash

set -euo pipefail

PATTERN='*_backup_[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]_[0-9][0-9][0-9][0-9][0-9][0-9]'

SEARCH_DIRS=(
  "$HOME"
  "$HOME/.config"
  "$HOME/.config/Code"
  "$HOME/.config/Cursor/User"
  "$HOME/.config/Cursor/User/snippets"
  "$HOME/.config/herdr"
  "$HOME/.claude"
  "$HOME/.claude/commands"
  "$HOME/.claude/agents"
  "$HOME/.claude/skills"
  "$HOME/.cursor"
  "$HOME/.cursor/commands"
  "$HOME/.cursor/agents"
  "$HOME/.cursor/skills"
  "$HOME/.cursor/rules"
)

find_backups() {
  local dir
  for dir in "${SEARCH_DIRS[@]}"; do
    [ -d "$dir" ] || continue
    find "$dir" -mindepth 1 -maxdepth 1 -name "$PATTERN" "$@" -print0
  done
}

cleanup_backups() {
  local links=() real=()

  mapfile -d '' links < <(find_backups -type l)
  mapfile -d '' real < <(find_backups ! -type l)

  echo "Symlink backups (no content):  ${#links[@]}"
  echo "Real file backups:             ${#real[@]}"

  if [ "${#real[@]}" -gt 0 ]; then
    echo
    echo "Review and remove these manually:"
    printf '  %s\n' "${real[@]}"
  fi

  if [ "${#links[@]}" -eq 0 ]; then
    return 0
  fi

  echo
  read -r -p "Remove the ${#links[@]} symlink backups? [y/N] " confirm
  if [ "$confirm" = "y" ]; then
    rm -f -- "${links[@]}"
    echo "Symlink backups removed."
  else
    echo "Aborted."
  fi
}

cleanup_backups
