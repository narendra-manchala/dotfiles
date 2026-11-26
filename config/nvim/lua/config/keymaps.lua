-- config/nvim/lua/config/keymaps.lua — global keymaps
-- Plugin-specific keys are defined in their respective plugin files.

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ── General ───────────────────────────────────────────────────────────────────
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)
map("n", "<leader>w", "<cmd>w<CR>", vim.tbl_extend("force", opts, { desc = "Save" }))
map("n", "<leader>q", "<cmd>q<CR>", vim.tbl_extend("force", opts, { desc = "Quit" }))
map("n", "<leader>Q", "<cmd>qa!<CR>", vim.tbl_extend("force", opts, { desc = "Force quit all" }))

-- ── Window navigation (synced with tmux via vim-tmux-navigator) ───────────────
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- ── Window resizing ───────────────────────────────────────────────────────────
map("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
map("n", "<C-Down>", "<cmd>resize -2<CR>", opts)
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts)
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)

-- ── Buffer navigation ─────────────────────────────────────────────────────────
map("n", "<S-h>", "<cmd>bprevious<CR>", vim.tbl_extend("force", opts, { desc = "Prev buffer" }))
map("n", "<S-l>", "<cmd>bnext<CR>", vim.tbl_extend("force", opts, { desc = "Next buffer" }))
map("n", "<leader>bd", "<cmd>bdelete<CR>", vim.tbl_extend("force", opts, { desc = "Delete buffer" }))

-- ── Telescope ─────────────────────────────────────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", vim.tbl_extend("force", opts, { desc = "Find files" }))
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", vim.tbl_extend("force", opts, { desc = "Live grep" }))
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", vim.tbl_extend("force", opts, { desc = "Recent files" }))
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", vim.tbl_extend("force", opts, { desc = "Buffers" }))
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", vim.tbl_extend("force", opts, { desc = "Help tags" }))
map("n", "<leader>fc", "<cmd>Telescope commands<CR>", vim.tbl_extend("force", opts, { desc = "Commands" }))
map(
  "n",
  "<leader>fs",
  "<cmd>Telescope lsp_document_symbols<CR>",
  vim.tbl_extend("force", opts, { desc = "Document symbols" })
)
map(
  "n",
  "<leader>fw",
  "<cmd>Telescope grep_string<CR>",
  vim.tbl_extend("force", opts, { desc = "Grep word under cursor" })
)

-- ── Oil file explorer ─────────────────────────────────────────────────────────
map("n", "<leader>e", "<cmd>Oil<CR>", vim.tbl_extend("force", opts, { desc = "File explorer (Oil)" }))
map("n", "-", "<cmd>Oil<CR>", vim.tbl_extend("force", opts, { desc = "Open parent dir" }))

-- ── LSP (defined here, overridden in LspAttach autocmd) ──────────────────────
-- gd, gr, K, <leader>ca, <leader>rn are set in autocmds.lua LspAttach

-- ── Trouble diagnostics ───────────────────────────────────────────────────────
map(
  "n",
  "<leader>xx",
  "<cmd>Trouble diagnostics toggle<CR>",
  vim.tbl_extend("force", opts, { desc = "Toggle diagnostics (Trouble)" })
)
map(
  "n",
  "<leader>xd",
  "<cmd>Trouble document_diagnostics toggle<CR>",
  vim.tbl_extend("force", opts, { desc = "Document diagnostics" })
)
map("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>", vim.tbl_extend("force", opts, { desc = "Location list" }))
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>", vim.tbl_extend("force", opts, { desc = "Quickfix list" }))

-- ── Lazygit / Terminal (via snacks.nvim) ──────────────────────────────────────
map("n", "<leader>gg", function()
  local ok, snacks = pcall(require, "snacks")
  if ok then
    snacks.lazygit()
  end
end, vim.tbl_extend("force", opts, { desc = "Lazygit" }))

map("n", "<leader>tt", function()
  local ok, snacks = pcall(require, "snacks")
  if ok then
    snacks.terminal()
  end
end, vim.tbl_extend("force", opts, { desc = "Terminal" }))

-- ── Format toggle ─────────────────────────────────────────────────────────────
-- <leader>uf toggled in editor.lua conform.nvim config

-- ── Visual mode: stay in indent mode ─────────────────────────────────────────
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- ── Move lines up/down ────────────────────────────────────────────────────────
map("n", "<A-j>", "<cmd>m .+1<CR>==", opts)
map("n", "<A-k>", "<cmd>m .-2<CR>==", opts)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)
