#!/usr/bin/env bash
# install.sh — idempotent dotfiles installer
#
# Usage: ./install.sh [OPTIONS]
#   --dry-run         Print actions without executing them
#   --no-brew         Skip Homebrew bundle install
#   --clean-nvim      Also back up Neovim data/state/cache dirs
#   --force           Skip all confirmation prompts
#   --non-interactive Treat shell as non-interactive (auto-detect: CI or no tty)

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP="$(date +%Y-%m-%d_%H-%M-%S)"
BACKUP_BASE="$HOME/.dotfiles-backup"

# Append -$PID if the timestamp dir already exists
BACKUP_DIR="$BACKUP_BASE/$TIMESTAMP"
if [[ -d "$BACKUP_DIR" ]]; then
  BACKUP_DIR="${BACKUP_DIR}-$$"
fi
MANIFEST_FILE="$BACKUP_DIR/manifest.txt"

# ── Parse flags ───────────────────────────────────────────────────────────────
DRY_RUN=false
SKIP_BREW=false
CLEAN_NVIM=false
FORCE=false
NON_INTERACTIVE=false

for arg in "$@"; do
  case "$arg" in
  --dry-run) DRY_RUN=true ;;
  --no-brew) SKIP_BREW=true ;;
  --clean-nvim) CLEAN_NVIM=true ;;
  --force) FORCE=true ;;
  --non-interactive) NON_INTERACTIVE=true ;;
  *)
    echo "Unknown flag: $arg" >&2
    exit 1
    ;;
  esac
done

# Auto-detect non-interactive
if [[ ! -t 0 ]] || [[ -n "${CI:-}" ]]; then
  NON_INTERACTIVE=true
fi

export DRY_RUN

# ── Source shared helpers ─────────────────────────────────────────────────────
# shellcheck source=scripts/backup.sh
source "$DOTFILES_DIR/scripts/backup.sh"

# ── Create backup directory ───────────────────────────────────────────────────
if [[ "$DRY_RUN" == "false" ]]; then
  mkdir -p "$BACKUP_DIR"
  printf '# dotfiles backup manifest\n# Created: %s\n# PID: %s\n\n' \
    "$TIMESTAMP" "$$" >"$MANIFEST_FILE"
fi

log "=== dotfiles installer ==="
log "DOTFILES_DIR : $DOTFILES_DIR"
log "BACKUP_DIR   : $BACKUP_DIR"
[[ "$DRY_RUN" == "true" ]] && warn "(dry-run mode — no changes will be made)"

# ── Confirm ───────────────────────────────────────────────────────────────────
if [[ "$FORCE" == "false" ]] && [[ "$NON_INTERACTIVE" == "false" ]]; then
  printf '\n%s\n' "This will back up and replace existing dotfiles. Continue? [y/N] "
  read -r REPLY
  [[ "$REPLY" =~ ^[Yy]$ ]] || {
    warn "Aborted."
    exit 0
  }
fi

# ── 1. Homebrew bundle ────────────────────────────────────────────────────────
if [[ "$SKIP_BREW" == "false" ]]; then
  if command -v brew &>/dev/null; then
    log "Installing Homebrew packages..."
    brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock || true
    if [[ "$(uname)" == "Darwin" ]]; then
      brew bundle --file="$DOTFILES_DIR/Brewfile.macos" --no-lock || true
    fi
    ok "Homebrew packages installed"
  else
    warn "brew not found — skipping package install"
  fi
fi

# ── 2. Bootstrap (XDG dirs, Zsh history migration, TPM) ──────────────────────
if [[ "$DRY_RUN" == "false" ]]; then
  bash "$DOTFILES_DIR/scripts/bootstrap.sh"
fi

# ── 3. Create all symlinks ────────────────────────────────────────────────────
log "Creating symlinks from links.conf..."
link_all

# ── 4. Set up Neovim (back up NvChad if --clean-nvim) ────────────────────────
if [[ "$CLEAN_NVIM" == "true" ]] && [[ "$DRY_RUN" == "false" ]]; then
  for nvim_dir in \
    "$HOME/.local/share/nvim" \
    "$HOME/.local/state/nvim" \
    "$HOME/.cache/nvim"; do
    if [[ -d "$nvim_dir" ]]; then
      backup_path "$nvim_dir"
      rm -rf "$nvim_dir"
      log "Cleaned: $nvim_dir"
    fi
  done
fi

# ── 5. Git identity setup ─────────────────────────────────────────────────────
GIT_LOCAL="$HOME/.config/git/local.gitconfig"
GIT_EXAMPLE="$DOTFILES_DIR/config/git/local.gitconfig.example"
# Also check the actual dotfiles dir path (since ~/.config/git may be symlinked there)
GIT_LOCAL_ALT="$DOTFILES_DIR/config/git/local.gitconfig"

if [[ ! -f "$GIT_LOCAL" ]] && [[ ! -f "$GIT_LOCAL_ALT" ]]; then
  if [[ "$NON_INTERACTIVE" == "true" ]]; then
    log "Non-interactive: copying local.gitconfig.example (edit it to add your identity)"
    cp "$GIT_EXAMPLE" "$GIT_LOCAL_ALT"
    chmod 600 "$GIT_LOCAL_ALT"
    warn "ACTION REQUIRED: edit $GIT_LOCAL_ALT (or ~/.config/git/local.gitconfig) with your git name & email"
  else
    printf '\nGit identity setup (this writes ~/.config/git/local.gitconfig)\n'
    printf 'Name  : '
    read -r GIT_NAME
    printf 'Email : '
    read -r GIT_EMAIL
    if [[ "$DRY_RUN" == "false" ]]; then
      cat >"$GIT_LOCAL" <<EOF
[user]
  name  = ${GIT_NAME}
  email = ${GIT_EMAIL}
EOF
      chmod 600 "$GIT_LOCAL"
      ok "Git identity written to $GIT_LOCAL"
    else
      log "[DRY-RUN] Would write git identity for: $GIT_NAME <$GIT_EMAIL>"
    fi
  fi
fi

# ── 6. Sync Neovim plugins (headless) ────────────────────────────────────────
if [[ "$DRY_RUN" == "false" ]] && command -v nvim &>/dev/null; then
  log "Syncing Neovim plugins (this may take a moment)..."
  nvim --headless "+Lazy! sync" +qa 2>&1 | tail -5 || true
  ok "Neovim plugins synced"
fi

# ── Done ──────────────────────────────────────────────────────────────────────
printf '\n'
ok "=== Installation complete! ==="
printf '\n'
printf '  Backup  : %s\n' "$BACKUP_DIR"
printf '  Manifest: %s\n' "$MANIFEST_FILE"
printf '\n'
printf '  Next steps:\n'
printf '    1. Restart your shell: exec zsh -l\n'
printf '    2. Edit ~/.config/git/local.gitconfig (name + email)\n'
printf '    3. Run: dotfiles doctor\n'
