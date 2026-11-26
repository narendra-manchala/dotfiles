-- config/nvim/lua/config/options.lua — editor options

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.shiftround = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.colorcolumn = ""
opt.cursorline = true
opt.showmode = false
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Files
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.writebackup = false

-- Performance
opt.updatetime = 200
opt.timeoutlen = 300
opt.lazyredraw = false

-- Completion
opt.completeopt = "menuone,noinsert,noselect"
opt.pumheight = 10

-- Clipboard
opt.clipboard = "unnamedplus"

-- Folding (uses treesitter when available)
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldenable = false
opt.foldlevel = 99

-- Misc
opt.conceallevel = 0
opt.fileencoding = "utf-8"
opt.mouse = "a"
opt.errorbells = false
opt.iskeyword:append("-")

-- Neovim 0.11+: disable built-in providers we don't use
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
