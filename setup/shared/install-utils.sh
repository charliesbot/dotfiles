#!/usr/bin/env bash

set -euo pipefail

# Shared utility functions for dotfiles installation

DOTFILE_LINKS=(
  "config/zshrc:$HOME/.zshrc"
  "config/nvim:$HOME/.config/nvim"
  "config/rex/init.lua:$HOME/.config/rex/init.lua"
  "config/worktrunk.toml:$HOME/.config/worktrunk/config.toml"
  "config/starship.toml:$HOME/.config/starship.toml"
  "config/ideavimrc:$HOME/.ideavimrc"
  "config/chai.toml:$HOME/chai.toml"
)

# Check if a command exists
check_command() {
  command -v "$1" &>/dev/null
}

# Suppress login message
suppress_login_message() {
  touch ~/.hushlogin
}

# Apply global Git defaults non-interactively
apply_vcs_config() {
  local git_name="${GIT_USER_NAME:-Charlie L}"
  local git_email="${GIT_USER_EMAIL:-charliesbot@gmail.com}"

  echo "Applying VCS configuration..."
  git config --global init.defaultBranch main
  git config --global rerere.enabled true
  git config --global remote.pushDefault origin
  git config --global user.name "$git_name"
  git config --global user.email "$git_email"
}

# Install Homebrew
install_brew() {
  if check_command brew; then
    echo "Homebrew is already installed."
  else
    echo "Installing Homebrew..."
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  if [[ "$(uname)" == "Darwin" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi
}

# Symlink dotfiles into $HOME from DOTFILE_LINKS
link_dotfiles() {
  local dotfiles_dir="${DOTFILES_DIR:-$HOME/dotfiles}"
  local entry rel src dst

  echo "Linking dotfiles..."
  mkdir -p "$HOME/projects"

  for entry in "${DOTFILE_LINKS[@]}"; do
    rel="${entry%%:*}"
    dst="${entry#*:}"
    src="$dotfiles_dir/$rel"

    mkdir -p "$(dirname "$dst")"
    if [[ -d "$dst" && ! -L "$dst" ]]; then
      rm -rf "$dst"
    fi
    ln -sfn "$src" "$dst"
  done
}

# Install packages from Brewfile
install_packages() {
  local dotfiles_dir="${DOTFILES_DIR:-$HOME/dotfiles}"

  echo "Installing packages from Brewfile..."
  brew bundle check --file="$dotfiles_dir/Brewfile" >/dev/null 2>&1 ||
    brew bundle install --file="$dotfiles_dir/Brewfile"

  if check_command gh; then
    if gh auth status &>/dev/null; then
      gh extension install github/gh-stack --force
    else
      echo "GitHub CLI not authenticated; skipping gh-stack install. Run 'gh extension install github/gh-stack' after 'gh auth login'."
    fi
  fi
}

# Install AI CLI tools
install_ai_tools() {
  echo "Installing AI CLI tools..."

  if check_command claude; then
    echo "Claude Code is already installed."
  else
    curl -fsSL https://claude.ai/install.sh | bash
  fi

  if check_command antigravity; then
    echo "Antigravity CLI is already installed."
  else
    curl -fsSL https://antigravity.google/cli/install.sh | bash
  fi

  if check_command rex; then
    rex skill setup
  fi

  echo "AI CLI tools installed."
}

# Install Android CLI
install_android_cli() {
  if check_command android; then
    echo "Android CLI is already installed."
    return
  fi

  echo "Installing Android CLI..."

  if [[ "$(uname)" == "Darwin" ]]; then
    curl -fsSL https://dl.google.com/android/cli/latest/darwin_arm64/install.sh | bash
  else
    curl -fsSL https://dl.google.com/android/cli/latest/linux_x86_64/install.sh | bash
  fi

  echo "Android CLI installed."
}

# Print completion message
print_completion() {
  echo -e "\n\n\n\nAll systems operational."
  echo "                 "
  echo " ┓     ┓•   ┓    "
  echo "┏┣┓┏┓┏┓┃┓┏┓┏┣┓┏┓╋"
  echo "┗┛┗┗┻┛ ┗┗┗ ┛┗┛┗┛┗"
  echo "                 "
  echo "Your development environment is ready! Blast off!"
}
