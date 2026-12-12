#!/usr/bin/env bash

set -euo pipefail

# Entrypoint: detects the OS and runs the appropriate setup script

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DOTFILES_DIR="$SCRIPT_DIR"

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
