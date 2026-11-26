# Maintenance

## Routine Updates

```bash
dotfiles update    # git pull --ff-only + re-link
```

Or manually:
```bash
cd ~/dotfiles
git pull --ff-only
./install.sh --no-brew
```

## Adding a New Config File

1. Add the file under `home/` or `config/`
2. Add a line to `links.conf`:
   ```
   config/myapp/config.toml -> ~/.config/myapp/config.toml
   ```
3. Run `dotfiles link` to create the symlink

## Updating Neovim Plugins

```bash
nvim                        # then :Lazy sync
# or headlessly:
nvim --headless "+Lazy! sync" +qa
# commit the updated lockfile:
git add config/nvim/lazy-lock.json && git commit -m "chore: update lazy-lock"
```

## Updating TPM Plugins

```bash
# In a tmux session:
# Prefix + U   (update all plugins)
# Prefix + I   (install missing plugins)
```

## Running Health Checks

```bash
dotfiles doctor
make test          # full lint + doctor suite
```

## Cleaning Stale Backups

```bash
make clean    # removes backups older than 30 days
```

## Benchmarking Shell Startup

```bash
# Run 5 times and average:
for i in {1..5}; do time zsh -i -c exit; done 2>&1
```

Target: < 200ms for interactive shell startup.
