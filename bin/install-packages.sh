#!/usr/bin/env bash

set -euo pipefail

# command:apt-package
PACKAGES=(
  git:git
  zsh:zsh
  curl:curl
  make:make
  tmux:tmux
  nvim:neovim
  kitty:kitty
  fzf:fzf
  xclip:xclip
  jq:jq
  rg:ripgrep
)

install_apt_packages() {
  local missing=() entry

  for entry in "${PACKAGES[@]}"; do
    command -v "${entry%%:*}" >/dev/null 2>&1 || missing+=("${entry#*:}")
  done

  if [ "${#missing[@]}" -eq 0 ]; then
    echo "apt packages already installed"
    return
  fi

  echo "Installing: ${missing[*]}"
  sudo apt-get update
  sudo apt-get install -y "${missing[@]}"
}

install_herdr() {
  if command -v herdr >/dev/null 2>&1 || [ -x "$HOME/.local/bin/herdr" ]; then
    echo "herdr already installed"
    return
  fi

  curl -fsSL https://herdr.dev/install.sh | sh
}

install_apt_packages
install_herdr
