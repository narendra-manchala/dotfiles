#!/usr/bin/env bash
# scripts/macos-defaults.sh — apply sensible macOS system defaults

set -euo pipefail

log()  { printf '\033[0;34m[defaults]\033[0m %s\n' "$*"; }

log "Applying macOS system defaults..."

# ── Finder ────────────────────────────────────────────────────────────────────
defaults write com.apple.finder AppleShowAllFiles YES
defaults write com.apple.finder ShowPathbar YES
defaults write com.apple.finder ShowStatusBar YES
defaults write NSGlobalDomain AppleShowAllExtensions YES
defaults write com.apple.finder _FXShowPosixPathInTitle YES
defaults write com.apple.finder FXDefaultSearchScope SCcf        # search current folder
defaults write com.apple.finder FXPreferredViewStyle Nlsv         # list view
defaults write com.apple.desktopservices DSDontWriteNetworkStores YES
defaults write com.apple.desktopservices DSDontWriteUSBStores YES

# ── Dock ──────────────────────────────────────────────────────────────────────
defaults write com.apple.dock autohide YES
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock show-recents NO
defaults write com.apple.dock tilesize -int 48
defaults write com.apple.dock minimize-to-application YES

# ── Keyboard ─────────────────────────────────────────────────────────────────
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# ── Screenshot ────────────────────────────────────────────────────────────────
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture type png
defaults write com.apple.screencapture disable-shadow YES

# ── Trackpad ─────────────────────────────────────────────────────────────────
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking YES
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false   # natural scroll off

# ── Safari & browsers ─────────────────────────────────────────────────────────
defaults write com.apple.Safari ShowFullURLInSmartSearchField YES

# ── Terminal / iTerm ─────────────────────────────────────────────────────────
# Use UTF-8 by default in Terminal.app
defaults write com.apple.terminal StringEncodings -array 4

# ── Activity Monitor ──────────────────────────────────────────────────────────
defaults write com.apple.ActivityMonitor ShowCategory -int 0  # all processes
defaults write com.apple.ActivityMonitor SortColumn -string "CPUUsage"
defaults write com.apple.ActivityMonitor SortDirection -int 0

# ── Restart affected apps ─────────────────────────────────────────────────────
for app in "Finder" "Dock" "SystemUIServer"; do
  killall "$app" &>/dev/null || true
done

log "macOS defaults applied — some changes require a logout/restart to take effect."
