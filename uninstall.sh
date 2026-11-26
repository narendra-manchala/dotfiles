#!/usr/bin/env bash
# uninstall.sh — remove dotfile symlinks and optionally restore from backup

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_BASE="$HOME/.dotfiles-backup"

log() { printf '\033[0;34m[dotfiles]\033[0m %s\n' "$*"; }
warn() { printf '\033[0;33m[dotfiles]\033[0m %s\n' "$*"; }
ok() { printf '\033[0;32m[dotfiles]\033[0m %s\n' "$*"; }

# ── Remove managed symlinks ───────────────────────────────────────────────────
log "Removing dotfiles symlinks..."

while IFS= read -r _line || [[ -n "$_line" ]]; do
  [[ -z "$_line" || "$_line" == \#* ]] && continue
  source="${_line%% -> *}"
  target="${_line#* -> }"
  source="${source#"${source%%[! ]*}"}"
  source="${source%"${source##*[! ]}"}"
  target="${target#"${target%%[! ]*}"}"
  target="${target%"${target##*[! ]}"}"
  [[ -z "$source" || -z "$target" ]] && continue
  target="${target/#\~/$HOME}"

  abs_source="$DOTFILES_DIR/$source"

  if [[ -L "$target" ]] && [[ "$(readlink "$target")" == "$abs_source" ]]; then
    rm "$target"
    ok "Removed symlink: $target"
  else
    warn "Skipping (not managed): $target"
  fi
done <"$DOTFILES_DIR/links.conf"

# ── Offer restore from backup ─────────────────────────────────────────────────
if [[ -d "$BACKUP_BASE" ]]; then
  mapfile -t backups < <(ls -1dt "$BACKUP_BASE"/*)
  if [[ ${#backups[@]} -gt 0 ]]; then
    printf '\nAvailable backups:\n'
    _i=0
    for b in "${backups[@]}"; do
      ((_i++)) || true
      printf '  %d) %s\n' "$_i" "$(basename "$b")"
    done
    printf '\nRestore from backup? Enter number (or press Enter to skip): '
    read -r choice
    if [[ -n "$choice" ]] && [[ "$choice" =~ ^[0-9]+$ ]]; then
      RESTORE_DIR="${backups[$((choice - 1))]}"
      if [[ -f "$RESTORE_DIR/manifest.txt" ]]; then
        log "Restoring from $RESTORE_DIR..."
        while IFS=' -> ' read -r orig _backup; do
          [[ "$orig" == \#* || -z "$orig" ]] && continue
          backup_file="$RESTORE_DIR/$(basename "$orig")"
          if [[ -e "$backup_file" ]]; then
            mkdir -p "$(dirname "$orig")"
            cp -a "$backup_file" "$orig"
            ok "Restored: $orig"
          fi
        done <"$RESTORE_DIR/manifest.txt"
      else
        warn "No manifest.txt found in $RESTORE_DIR"
      fi
    fi
  fi
fi

ok "Uninstall complete."
