# ~/.zshrc — interactive shell configuration
# Sourced only for interactive shells.

# ── XDG dirs (guard: .zshenv may not have run in some edge cases) ─────────────
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

export ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"

# ── History ───────────────────────────────────────────────────────────────────
mkdir -p "$XDG_STATE_HOME/zsh"
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt HIST_IGNORE_SPACE

# ── Completion with cached zcompdump ─────────────────────────────────────────
# Strip legacy oh-my-zsh paths from fpath if inherited from parent process
fpath=(${fpath:#*oh-my-zsh*})

mkdir -p "$XDG_CACHE_HOME/zsh"
_zcompdump="$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
autoload -Uz compinit
# Only regenerate the dump once every 24 hours for fast startup
# -u: silently allow all directories without prompting on permission quirks
if [[ -n $_zcompdump(#qN.mh+24) ]]; then
  compinit -u -d "$_zcompdump"
else
  compinit -C -d "$_zcompdump"
fi
unset _zcompdump

# ── Keybindings ───────────────────────────────────────────────────────────────
bindkey -e  # Emacs keybindings

# Ctrl+Left / Ctrl+Right word navigation
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
# Home / End
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
# Delete
bindkey '^[[3~' delete-char

# ── Load modules ─────────────────────────────────────────────────────────────
_zsh_config="$XDG_CONFIG_HOME/zsh"
for _module in options aliases functions plugins prompt; do
  [[ -f "$_zsh_config/$_module.zsh" ]] && source "$_zsh_config/$_module.zsh"
done
unset _zsh_config _module

# ── Optional: Fig hooks (only if Fig is installed) ────────────────────────────
if [[ -d "$HOME/.fig" ]]; then
  [[ -f "$HOME/.fig/shell/zshrc.pre.zsh" ]] && source "$HOME/.fig/shell/zshrc.pre.zsh"
  [[ -f "$HOME/.fig/shell/zshrc.post.zsh" ]] && source "$HOME/.fig/shell/zshrc.post.zsh"
fi

# ── Local overrides (gitignored) ─────────────────────────────────────────────
[[ -f "$XDG_CONFIG_HOME/zsh/local.zsh" ]]   && source "$XDG_CONFIG_HOME/zsh/local.zsh"
[[ -f "$XDG_CONFIG_HOME/zsh/secrets.zsh" ]] && source "$XDG_CONFIG_HOME/zsh/secrets.zsh"
