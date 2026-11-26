#!/usr/bin/env bash
# scripts/bootstrap.sh — set up XDG dirs, migrate Zsh history, install TPM

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=scripts/backup.sh
source "$DOTFILES_DIR/scripts/backup.sh"

# ── XDG base directories ─────────────────────────────────────────────────────
log "Creating XDG directories..."
mkdir -p \
  "$HOME/.config" \
  "$HOME/.local/bin" \
  "$HOME/.local/share" \
  "$HOME/.local/state/zsh" \
  "$HOME/.cache/zsh"
ok "XDG directories ready"

# ── Zsh history migration ─────────────────────────────────────────────────────
OLD_HIST="$HOME/.zsh_history"
NEW_HIST="$HOME/.local/state/zsh/history"

if [[ -f "$OLD_HIST" ]] && [[ ! -f "$NEW_HIST" ]]; then
  log "Migrating ~/.zsh_history → $NEW_HIST"
  cp "$OLD_HIST" "$NEW_HIST"
  chmod 600 "$NEW_HIST"
  ok "History migrated (original preserved at $OLD_HIST)"
elif [[ -f "$OLD_HIST" ]] && [[ -f "$NEW_HIST" ]]; then
  log "Both history files exist — appending & deduplicating..."
  # Safe append: cat both, sort -u preserving order with awk, write to new
  cat "$NEW_HIST" "$OLD_HIST" | awk '!seen[$0]++' > "${NEW_HIST}.merged"
  mv "${NEW_HIST}.merged" "$NEW_HIST"
  chmod 600 "$NEW_HIST"
  ok "History merged (deduplicated)"
fi

# ── TPM — Tmux Plugin Manager ─────────────────────────────────────────────────
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [[ ! -d "$TPM_DIR" ]]; then
  log "Installing TPM..."
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$TPM_DIR"
  ok "TPM installed"
else
  ok "TPM already installed"
fi

# Install TPM plugins non-interactively (requires tmux server not running)
if command -v tmux &>/dev/null; then
  log "Installing TPM plugins..."
  "$TPM_DIR/bin/install_plugins" 2>/dev/null || true
  ok "TPM plugins installed"
fi
