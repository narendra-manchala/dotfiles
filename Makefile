DOTFILES := $(shell pwd)
BACKUP_DIR := $(HOME)/.dotfiles-backup

.PHONY: help install link unlink doctor update brew nvim-sync test clean

help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Full install: brew + link + nvim-sync
	@bash $(DOTFILES)/install.sh

link: ## Create symlinks only (delegates to scripts/backup.sh logic)
	@bash $(DOTFILES)/install.sh --no-brew

unlink: ## Remove symlinks managed by dotfiles
	@bash $(DOTFILES)/uninstall.sh

doctor: ## Run health checks
	@bash $(DOTFILES)/bin/dotfiles-doctor

update: ## Pull latest changes and re-link
	@git -C $(DOTFILES) pull --ff-only
	@$(MAKE) link

brew: ## Install Brewfile dependencies
	@brew bundle --file=$(DOTFILES)/Brewfile
	@[ "$$(uname)" = "Darwin" ] && brew bundle --file=$(DOTFILES)/Brewfile.macos || true

nvim-sync: ## Headlessly sync Neovim lazy.nvim plugins
	@nvim --headless "+Lazy! sync" +qa 2>&1 | tail -5

test: ## Run all validation checks
	@echo "==> zsh -n on all Zsh files"
	@find $(DOTFILES) -name '*.zsh' -o -name '.zshrc' -o -name '.zshenv' -o -name '.zprofile' | \
		xargs -I{} zsh -n {}
	@echo "==> shellcheck on scripts"
	@find $(DOTFILES)/scripts $(DOTFILES)/bin -type f | \
		xargs shellcheck -S warning
	@echo "==> shfmt check on .sh files and bin/*"
	@find $(DOTFILES)/scripts -name '*.sh' | xargs shfmt -d
	@find $(DOTFILES)/bin -type f | xargs shfmt -d
	@echo "==> stylua check on nvim config"
	@stylua --check $(DOTFILES)/config/nvim/
	@echo "==> doctor"
	@$(MAKE) doctor

clean: ## Remove stale backups older than 30 days
	@find $(BACKUP_DIR) -maxdepth 1 -type d -mtime +30 -exec rm -rf {} + && \
		echo "Cleaned stale backups"
