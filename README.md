# charliesbot's Dotfiles

```
Brewfile   — Homebrew CLI formulae and macOS casks
config/    — dotfiles that get symlinked (zshrc, nvim, rex, etc.)
setup/     — machine provisioning scripts (macos)
setup.sh   — entrypoint (full bootstrap, --links, --packages)
```

## Bootstrap

### macOS

```bash
xcode-select --install
git clone https://github.com/charliesbot/dotfiles.git ~/dotfiles
cd ~/dotfiles && bash setup.sh
```

## Day-to-Day Sync

```bash
bash setup.sh --links     # relink dotfiles into $HOME
bash setup.sh --packages  # install or update Brewfile dependencies
```
