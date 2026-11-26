-- config/nvim/init.lua — Entry point
vim.g.mapleader = " "
vim.g.maplocalleader = ","

require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")
