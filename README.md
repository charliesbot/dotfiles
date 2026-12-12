# charliesbot's Dotfiles

```
config/    — dotfiles that get symlinked (zshrc, nvim, ghostty, herdr, etc.)
setup/     — machine provisioning scripts (macos)
setup.sh   — entrypoint (detects OS, runs the right installer)
```

## Bootstrap

### macOS

```bash
xcode-select --install
git clone https://github.com/charliesbot/dotfiles.git ~/dotfiles
cd ~/dotfiles && bash setup.sh
```
