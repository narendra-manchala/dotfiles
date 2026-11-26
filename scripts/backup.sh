#!/usr/bin/env bash
# scripts/backup.sh — shared backup + linking logic used by install.sh, uninstall.sh, and bin/dotfiles
# Source this file; do not execute it directly.
# Requires: DOTFILES_DIR, BACKUP_DIR (timestamp dir), MANIFEST_FILE to be set.

set -euo pipefail

# ── Helpers ───────────────────────────────────────────────────────────────────
log() { printf '\033[0;34m[dotfiles]\033[0m %s\n' "$*"; }
warn() { printf '\033[0;33m[dotfiles]\033[0m %s\n' "$*"; }
err() { printf '\033[0;31m[dotfiles]\033[0m %s\n' "$*" >&2; }
ok() { printf '\033[0;32m[dotfiles]\033[0m %s\n' "$*"; }

# backup_path <target>  — move existing file/dir/symlink into $BACKUP_DIR
backup_path() {
  local target="$1"
  local base
  base="$(basename "$target")"
  local dest="$BACKUP_DIR/$base"
  # If a collision exists in the backup dir, add a suffix
  local n=1
  while [[ -e "$dest" ]]; do
    dest="$BACKUP_DIR/${base}.${n}"
    ((n++))
  done
  cp -a "$target" "$dest"
  printf '%s -> %s\n' "$target" "$dest" >>"$MANIFEST_FILE"
  log "Backed up $target → $dest"
}

# safe_link <source> <target>
#   - If target already points to source: skip
#   - If target is anything else: back up then symlink
safe_link() {
  local source="$1"
  local target="$2"
  local dry="${DRY_RUN:-false}"

  # Resolve ~ in target
  target="${target/#\~/$HOME}"

  if [[ "$dry" == "true" ]]; then
    log "[DRY-RUN] Would link: $source -> $target"
    return
  fi

  # If already a correct symlink, skip
  if [[ -L "$target" ]] && [[ "$(realpath "$target" 2>/dev/null)" == "$(realpath "$source" 2>/dev/null)" ]]; then
    ok "Already linked: $target"
    return
  fi

  # Ensure parent directory exists
  mkdir -p "$(dirname "$target")"

  # Back up anything that's in the way
  if [[ -e "$target" ]] || [[ -L "$target" ]]; then
    backup_path "$target"
    rm -rf "$target"
  fi

  ln -s "$source" "$target"
  ok "Linked: $target → $source"
}

# link_all — read links.conf and call safe_link for each mapping
link_all() {
  local conf="$DOTFILES_DIR/links.conf"
  while IFS= read -r line || [[ -n "$line" ]]; do
    # Skip comments and blank lines
    [[ -z "$line" || "$line" == \#* ]] && continue
    # Split on ' -> '
    local source target
    source="${line%% -> *}"
    target="${line#* -> }"
    # Trim leading/trailing whitespace
    source="${source#"${source%%[! ]*}"}"
    source="${source%"${source##*[! ]}"}"
    target="${target#"${target%%[! ]*}"}"
    target="${target%"${target##*[! ]}"}"
    [[ -z "$source" || -z "$target" ]] && continue
    safe_link "$DOTFILES_DIR/$source" "$target"
  done <"$conf"
}
