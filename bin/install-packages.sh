#!/usr/bin/env bash

set -euo pipefail

# Debian, command:apt-package.
APT_PACKAGES=(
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

# macOS, command:brew-formula. git, zsh, curl, make and pbcopy come with the
# system or the Xcode Command Line Tools.
BREW_FORMULAE=(
  tmux:tmux
  nvim:neovim
  fzf:fzf
  jq:jq
  rg:ripgrep
)

# macOS casks: the terminal and the font kitty.conf uses.
BREW_CASKS=(
  kitty
  font-jetbrains-mono-nerd-font
)

install_apt_packages() {
  local missing=() entry

  for entry in "${APT_PACKAGES[@]}"; do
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

install_brew_packages() {
  local missing=() entry cask

  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew not found, install it first: https://brew.sh" >&2
    exit 1
  fi

  for entry in "${BREW_FORMULAE[@]}"; do
    command -v "${entry%%:*}" >/dev/null 2>&1 || missing+=("${entry#*:}")
  done

  if [ "${#missing[@]}" -eq 0 ]; then
    echo "brew formulae already installed"
  else
    echo "Installing: ${missing[*]}"
    brew install "${missing[@]}"
  fi

  for cask in "${BREW_CASKS[@]}"; do
    if brew list --cask "$cask" >/dev/null 2>&1; then
      echo "$cask already installed"
    else
      brew install --cask "$cask"
    fi
  done
}

install_herdr() {
  if command -v herdr >/dev/null 2>&1 || [ -x "$HOME/.local/bin/herdr" ]; then
    echo "herdr already installed"
    return
  fi

  curl -fsSL https://herdr.dev/install.sh | sh
}

case "$(uname -s)" in
  Darwin) install_brew_packages ;;
  *) install_apt_packages ;;
esac

install_herdr
