#!/usr/bin/env bash

set -euo pipefail

# macOS-specific dotfiles installation script

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="${DOTFILES_DIR:-$(cd "$SCRIPT_DIR/../.." && pwd)}"

source "$SCRIPT_DIR/../shared/install-utils.sh"

# Configure macOS system defaults
configure_macos_defaults() {
  echo "Configuring macOS system defaults..."

  # Keyboard: disable key repeat delay (enable key repeat instead of special characters)
  defaults write -g ApplePressAndHoldEnabled -bool false

  # Keyboard: enable full keyboard access for all controls (e.g. enable Tab in modal dialogs)
  defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

  # Keyboard: set global key repeat speed to maximum and initial delay to minimum
  defaults write -g KeyRepeat -int 1
  defaults write -g InitialKeyRepeat -int 10

  # Window Manager: disable margins of tiled windows
  defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

  # Dock: only show when moving pointer to the screen edge
  defaults write com.apple.dock autohide -bool true

  # Dock: don't automatically rearrange Spaces based on most recent use
  defaults write com.apple.dock mru-spaces -bool false

  # Dock: group windows by application in Mission Control
  defaults write com.apple.dock expose-group-apps -bool true

  # Disable all Hot Corners
  disable_dock_hot_corners

  echo "macOS defaults configured. You may need to restart for some changes to take effect."
}

# Disable all Dock hot corners
disable_dock_hot_corners() {
  local corner
  local corners=(bl br tl tr)

  for corner in "${corners[@]}"; do
    defaults write com.apple.dock "wvous-$corner-corner" -int 0
    defaults write com.apple.dock "wvous-$corner-modifier" -int 0
  done
}

# Install Xcode Command Line Tools
install_xcode_tools() {
  echo "Checking for Xcode Command Line Tools..."

  if xcode-select -p &>/dev/null; then
    echo "Xcode Command Line Tools already installed."
  else
    echo "Installing Xcode Command Line Tools..."
    xcode-select --install

    echo "Please complete the Xcode Command Line Tools installation in the dialog that appeared."
    echo "Press Enter after the installation is complete..."
    read
  fi
}

# Switch dotfiles remote to SSH when already authenticated with GitHub
setup_github_ssh() {
  if ! check_command gh; then
    echo "gh not found, skipping GitHub SSH setup."
    return
  fi

  if ! gh auth status &>/dev/null; then
    echo "GitHub CLI not authenticated. Run 'gh auth login --web --git-protocol ssh' when ready."
    return
  fi

  local remote_url
  remote_url=$(git -C "$DOTFILES_DIR" remote get-url origin)
  if [[ "$remote_url" == https://* ]]; then
    echo "Switching dotfiles remote to SSH..."
    git -C "$DOTFILES_DIR" remote set-url origin git@github.com:charliesbot/dotfiles.git
  fi
}

# Main setup function for macOS
setup_macos() {
  echo -e "Setting up dotfiles for macOS...\n"

  suppress_login_message
  install_xcode_tools
  configure_macos_defaults
  apply_vcs_config
  link_dotfiles
  install_brew
  install_packages
  install_android_cli
  install_ai_tools
  setup_github_ssh
  print_completion
}

if [[ "$(uname)" != "Darwin" ]]; then
  echo "This script is designed for macOS only. Detected OS: $(uname)"
  exit 1
fi

setup_macos
