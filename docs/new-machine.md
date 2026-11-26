# New Machine Setup

## 1. Install Xcode Command Line Tools

```bash
xcode-select --install
```

## 2. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
```

## 3. Clone Dotfiles

```bash
git clone https://github.com/narendramanchala/dotfiles ~/dotfiles
```

## 4. Run Installer

```bash
cd ~/dotfiles
./install.sh
```

This will:
- Install Brewfile packages (nvim, tmux, starship, bat, eza, fzf, zoxide, etc.)
- Bootstrap XDG directories
- Create all symlinks from `links.conf`
- Migrate Zsh history (if exists)
- Install TPM + tmux plugins
- Sync Neovim plugins headlessly
- Prompt for Git identity

## 5. Set Git Identity

```bash
# If not prompted during install:
cat > ~/.config/git/local.gitconfig <<EOF
[user]
  name  = Your Name
  email = you@example.com
EOF
chmod 600 ~/.config/git/local.gitconfig
```

## 6. Install Fonts

```bash
brew install --cask font-meslo-lg-nerd-font
```
Then set your terminal to use **MesloLGS Nerd Font** (or any Nerd Font).

## 7. macOS Defaults (Optional)

```bash
bash ~/dotfiles/scripts/macos-defaults.sh
```

## 8. Verify Everything

```bash
exec zsh -l
dotfiles doctor
```

## 9. Machine-Local Config

```bash
# Copy and edit the local override template
cp ~/.config/zsh/local.zsh.example ~/.config/zsh/local.zsh
nvim ~/.config/zsh/local.zsh
```

## Checklist

- [ ] Xcode CLI tools installed
- [ ] Homebrew installed + eval'd
- [ ] Dotfiles cloned to `~/dotfiles`
- [ ] `./install.sh` ran successfully
- [ ] Git name/email set in `~/.config/git/local.gitconfig`
- [ ] Nerd Font installed + terminal configured
- [ ] `dotfiles doctor` passes with 0 errors
- [ ] `exec zsh -l` — shell feels fast
