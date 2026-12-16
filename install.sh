#!/usr/bin/env bash
# install.sh — deploy dotfiles via GNU Stow
#
# Run this from the root of the dotfiles repo:
#   ./install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=(niri nano foot fontconfig wallpapers zsh xcompose)

echo "==> Dotfiles installer"
echo "Repo directory: $REPO_DIR"
echo

# --- Check dependencies -----------------------------------------------------

if ! command -v stow &> /dev/null; then
  echo "ERROR: GNU Stow is not installed."
  echo "  openSUSE Tumbleweed: sudo zypper install stow"
  echo "  Void Linux:          sudo xbps-install stow"
  exit 1
fi

# --- Submodules --------------------------------------------------------------

echo "==> Ensuring submodules are initialized..."
git -C "$REPO_DIR" submodule update --init --recursive
echo

# --- Stow each package --------------------------------------------------------

cd "$REPO_DIR"

for pkg in "${PACKAGES[@]}"; do
  if [ -d "$pkg" ]; then
    echo "==> Stowing '$pkg'..."
    stow --target="$HOME" --restow "$pkg"
  else
    echo "==> Skipping '$pkg' (folder not found)"
  fi
done

echo
echo "==> Dotfiles linked successfully."
echo

# --- Optional: set zsh as default shell --------------------------------------

if command -v zsh &> /dev/null; then
  read -r -p "Set zsh as your default shell now? [y/N] " reply
  if [[ "$reply" =~ ^[Yy]$ ]]; then
    chsh -s "$(command -v zsh)"
    echo "Default shell changed to zsh. Log out and back in for it to take effect."
  fi
else
  echo "NOTE: zsh is not installed, so it wasn't set as the default shell."
  echo "  openSUSE Tumbleweed: sudo zypper install zsh"
  echo "  Void Linux:          sudo xbps-install zsh"
fi

echo
echo "==> Reminder: GTK theme and icons are git submodules under themes/ and icons/."
echo "    You'll still need to link or copy them into ~/.themes and ~/.icons manually,"
echo "    since that path can vary by distro."
echo
echo "==> Reminder: Stylus styles can't be auto-installed."
echo "    Import stylus/wikipedia-styles.json manually from Stylus's management page."
