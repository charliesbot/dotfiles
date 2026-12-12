#!/usr/bin/env bash

set -euo pipefail

# Entrypoint: dispatches full OS bootstrap or day-to-day sync actions

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DOTFILES_DIR="$SCRIPT_DIR"

source "$SCRIPT_DIR/setup/shared/install-utils.sh"

usage() {
    cat <<'EOF'
Usage: bash setup.sh [--links | --packages | -h | --help]

  (no args)   Run full machine bootstrap for the current OS
  --links     Relink dotfiles from config/ into $HOME
  --packages  Install Homebrew dependencies from Brewfile
  -h, --help  Show this help message
EOF
}

case "${1:-}" in
--links)
    link_dotfiles
    ;;
--packages)
    install_brew
    install_packages
    ;;
-h|--help)
    usage
    ;;
"")
    case "$(uname)" in
    Darwin)
        echo "macOS detected. Starting setup..."
        bash "$SCRIPT_DIR/setup/macos/install-macos.sh"
        ;;
    *)
        echo "Unsupported OS: $(uname). Only macOS is currently supported."
        exit 1
        ;;
    esac
    ;;
*)
    echo "Unknown option: $1" >&2
    usage >&2
    exit 1
    ;;
esac
