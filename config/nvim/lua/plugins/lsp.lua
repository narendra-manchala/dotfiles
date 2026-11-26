-- plugins/lsp.lua — LSP, Mason, and conditional server enabling
-- Uses Neovim 0.11+ native vim.lsp.config / vim.lsp.enable APIs

return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "mason-org/mason.nvim", build = ":MasonUpdate" },
      "mason-org/mason-lspconfig.nvim",
      -- blink.cmp provides LSP capabilities
      "saghen/blink.cmp",
    },
    config = function()
      -- ── Diagnostic configuration ───────────────────────────────────────────
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
        float = {
          border = "rounded",
          source = "always",
        },
      })

      -- ── Mason setup ───────────────────────────────────────────────────────
      require("mason").setup({
        ui = {
          border = "rounded",
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })

      -- ── Servers always auto-installed ─────────────────────────────────────
      local always_installed = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "bashls",
        "jsonls",
        "yamlls",
        "html",
        "cssls",
      }

      require("mason-lspconfig").setup({
        ensure_installed = always_installed,
        automatic_installation = false,
        handlers = {
          -- Default handler for all always-installed servers
          function(server_name)
            local capabilities = require("blink.cmp").get_lsp_capabilities()
            require("lspconfig")[server_name].setup({
              capabilities = capabilities,
            })
          end,
          -- Lua LS: configure for Neovim
          ["lua_ls"] = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()
            require("lspconfig").lua_ls.setup({
              capabilities = capabilities,
              settings = {
                Lua = {
                  runtime = { version = "LuaJIT" },
                  workspace = {
                    checkThirdParty = false,
                    library = vim.api.nvim_get_runtime_file("", true),
                  },
                  diagnostics = { globals = { "vim" } },
                  telemetry = { enable = false },
                  format = { enable = false }, -- use stylua instead
                },
              },
            })
          end,
        },
      })

      -- ── On-demand / conditional LSPs (Neovim 0.11+ vim.lsp.config API) ───
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Docker
      if vim.fn.executable("docker-langserver") == 1 then
        vim.lsp.config("dockerls", {
          capabilities = capabilities,
        })
        vim.lsp.enable("dockerls")
      end

      -- Go
      if vim.fn.executable("gopls") == 1 then
        vim.lsp.config("gopls", {
          capabilities = capabilities,
          settings = {
            gopls = {
              analyses = { unusedparams = true },
              staticcheck = true,
              gofumpt = true,
            },
          },
        })
        vim.lsp.enable("gopls")
      end

      -- Rust
      if vim.fn.executable("rust-analyzer") == 1 then
        vim.lsp.config("rust_analyzer", {
          capabilities = capabilities,
          settings = {
            ["rust-analyzer"] = {
              checkOnSave = { command = "clippy" },
              cargo = { allFeatures = true },
            },
          },
        })
        vim.lsp.enable("rust_analyzer")
      end
    end,
  },
}
