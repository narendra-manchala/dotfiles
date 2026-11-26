# config/zsh/plugins.zsh — third-party plugin initialization

# ── fzf ───────────────────────────────────────────────────────────────────────
if command -v fzf &>/dev/null; then
  # Try Homebrew-managed fzf shell integration first
  _fzf_base="$(brew --prefix 2>/dev/null)/opt/fzf"
  if [[ -f "$_fzf_base/shell/key-bindings.zsh" ]]; then
    source "$_fzf_base/shell/key-bindings.zsh"
  fi
  if [[ -f "$_fzf_base/shell/completion.zsh" ]]; then
    source "$_fzf_base/shell/completion.zsh"
  fi
  unset _fzf_base

  export FZF_DEFAULT_OPTS='
    --height 40%
    --layout=reverse
    --border=rounded
    --prompt="  "
    --pointer="▶"
    --marker="✓"
    --color=bg+:#1e2030,spinner:#c8d3f5,hl:#ff966c
    --color=fg:#c8d3f5,header:#ff966c,info:#82aaff,pointer:#c8d3f5
    --color=marker:#c3e88d,fg+:#c8d3f5,prompt:#82aaff,hl+:#ff966c
  '
  # Use fd for fzf if available
  if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  fi
fi

# ── zoxide (smart cd) ─────────────────────────────────────────────────────────
if command -v zoxide &>/dev/null; then
  eval "$(zoxide init zsh)"
fi

# ── direnv ────────────────────────────────────────────────────────────────────
if command -v direnv &>/dev/null; then
  eval "$(direnv hook zsh)"
fi

# ── Zsh plugins (Homebrew on macOS / Linuxbrew / Linux distro packages) ───────
for _prefix in "${HOMEBREW_PREFIX:-}" /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew /usr; do
  [[ -z "$_prefix" || ! -d "$_prefix" ]] && continue
  _share="$_prefix/share"

  # zsh-completions (must come before compinit — here we just add to fpath)
  if [[ -d "$_share/zsh-completions" ]]; then
    fpath=("$_share/zsh-completions" $fpath)
  fi

  # zsh-autosuggestions
  if [[ -f "$_share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
    source "$_share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
    export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
  fi

  # zsh-syntax-highlighting (must come BEFORE history-substring-search)
  if [[ -f "$_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$_share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  fi

  # zsh-history-substring-search
  if [[ -f "$_share/zsh-history-substring-search/zsh-history-substring-search.zsh" ]]; then
    source "$_share/zsh-history-substring-search/zsh-history-substring-search.zsh"
    # Bind Up/Down arrows for history substring search
    bindkey '^[[A' history-substring-search-up
    bindkey '^[[B' history-substring-search-down
    bindkey '^P' history-substring-search-up
    bindkey '^N' history-substring-search-down
  fi

  [[ -d "$_share/zsh-completions" ]] && break
done
unset _prefix _share
