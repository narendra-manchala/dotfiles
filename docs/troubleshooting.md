# Troubleshooting

## Shell startup is slow

```bash
# Profile startup:
zsh -i -c 'zprof' 2>&1 | head -30
# Add to top of .zshrc temporarily:
zmodload zsh/zprof
```

Common causes:
- `compinit` running every shell → check `~/.cache/zsh/zcompdump-*` timestamp
- `nvm` or `rvm` loading eagerly → move to `local.zsh`, load lazily

## `compinit: insecure directories` warning

```bash
chmod go-w "$(brew --prefix)/share"
chmod -R go-w "$(brew --prefix)/share/zsh"
```

## Starship glyphs show as boxes

Install a Nerd Font:
```bash
brew install --cask font-meslo-lg-nerd-font
```
Then set your terminal font to **MesloLGS NF** or any Nerd Font.

## Neovim: plugins not loading

```bash
nvim --headless "+Lazy! restore" +qa   # restore to lockfile
# or
nvim --headless "+Lazy! sync" +qa      # re-sync
```

Check Mason: `:Mason` to see installed LSP servers.

## Tmux: prefix not working

Ensure `~/.tmux.conf` is symlinked:
```bash
ls -la ~/.tmux.conf
dotfiles link
```

Reload config inside tmux: `Prefix + r`

## Git: `delta` not found

```bash
brew install git-delta
# Verify:
git config --global core.pager
```

## `dotfiles doctor` reports missing symlink

```bash
dotfiles link
# or for a specific file:
ln -sf ~/dotfiles/config/starship.toml ~/.config/starship.toml
```

## Rolling back a failed install

```bash
dotfiles restore    # pick the latest backup
# or manually:
ls ~/.dotfiles-backup/
cp -a ~/.dotfiles-backup/YYYY-MM-DD_HH-MM-SS/.zshrc ~/.zshrc
```
