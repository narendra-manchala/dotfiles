# config/zsh/aliases.zsh — guard-checked command aliases

# ── eza (ls replacement) ──────────────────────────────────────────────────────
if command -v eza &>/dev/null; then
  alias ls='eza --group-directories-first --icons'
  alias ll='eza -lh --group-directories-first --icons --git'
  alias la='eza -lah --group-directories-first --icons --git'
  alias lt='eza --tree --level=2 --icons'
  alias llt='eza -lh --tree --level=2 --icons'
fi

# ── bat (cat replacement) ─────────────────────────────────────────────────────
if command -v bat &>/dev/null; then
  alias cat='bat --paging=never'
fi

# ── yazi (file manager with cwd-on-exit) ─────────────────────────────────────
if command -v yazi &>/dev/null; then
  function y() {
    local tmp
    tmp="$(mktemp -t 'yazi-cwd')"
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(cat -- "$tmp")" && [[ -n "$cwd" ]] && [[ "$cwd" != "$PWD" ]]; then
      builtin cd -- "$cwd" || return
    fi
    rm -f -- "$tmp"
  }
fi

# ── Git ───────────────────────────────────────────────────────────────────────
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gcm='git commit -m'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gd='git diff'
alias gds='git diff --staged'
alias gf='git fetch --prune'
alias gl='git pull'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gst='git status -sb'
alias gwip='git add -A && git commit -m "WIP [skip ci]"'
alias gundo='git reset --soft HEAD~1'

# ── tmux ─────────────────────────────────────────────────────────────────────
alias ta='tmux attach -t'
alias tn='tmux new-session -s'
alias tl='tmux list-sessions'
alias tk='tmux kill-session -t'

# ── Dotfiles management ───────────────────────────────────────────────────────
alias dots='dotfiles'
alias dots-edit='dotfiles edit'
alias dots-cd='cd ~/dotfiles'

# ── Safety ────────────────────────────────────────────────────────────────────
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -p'

# ── Misc convenience ─────────────────────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias c='clear'
alias q='exit'
alias path='echo $PATH | tr ":" "\n"'
alias reload='exec $SHELL -l'

# ── NOTE: The following are intentionally NOT aliased by default
# ──   grep, find, du, top — document optional overrides in local.zsh.example
