# Design Decisions

## Why Zsh without Oh My Zsh?

Oh My Zsh adds ~200–500ms to startup time due to its plugin loading, theme evaluation, and large `compinit` calls. The modular approach here loads only what's needed:
- `options.zsh` → setopt
- `aliases.zsh` → guarded aliases
- `plugins.zsh` → guard-checked Homebrew plugins only

Result: **< 150ms** startup vs. 400–800ms with OMZ + Powerlevel10k.

## Why Starship instead of Powerlevel10k?

- Written in Rust → fast, no Zsh-specific hacks required
- Cross-shell: same prompt in Bash, Fish, Nushell if needed
- Single TOML config
- Automatic language version detection without manual configuration

## Why lazy.nvim instead of NvChad?

NvChad provides a beautiful preset but couples the UI layer tightly to upstream changes, making deep customisation harder. `lazy.nvim` gives:
- Full control over every plugin
- Lazy-loading by event/cmd/keys for fast startup
- Official lockfile (`lazy-lock.json`) for reproducibility
- Neovim 0.11+ native LSP APIs (`vim.lsp.config` / `vim.lsp.enable`)

## Why blink.cmp instead of nvim-cmp?

blink.cmp is written in Rust + Lua with a significantly faster completion pipeline and native fzf-style fuzzy matching. As of 2024/2025 it has become the community standard for performance-sensitive setups.

## Why links.conf as single source of truth?

Drift between `install.sh`, `Makefile`, and `uninstall.sh` is a common failure mode in dotfile repos. A single declarative `links.conf` means:
- Adding a new config = one line in one file
- All tools read the same mapping → no drift
- Easy to audit: `cat links.conf`

## Why not track `lazy-lock.json`?

Optionally tracked — `lazy-lock.json` is in `.gitignore` by default because:
- Plugin updates are frequent and generate noisy commits
- Different machines may need different plugin versions
- Run `nvim --headless "+Lazy! restore" +qa` to pin to lockfile

Uncomment the `.gitignore` line to start tracking it for reproducibility.

## Why keep ~/.oh-my-zsh untouched?

Instant rollback: if the new config fails, `source ~/.oh-my-zsh/oh-my-zsh.sh` in `.zshrc` immediately restores the old environment. Deleting it would make rollback destructive.
