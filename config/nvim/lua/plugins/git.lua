-- plugins/git.lua — gitsigns

return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      current_line_blame = true,
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol",
        delay = 500,
      },
      current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> • <summary>",
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = vim.keymap.set

        local function bmap(mode, lhs, rhs, desc)
          map(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        -- Navigation
        bmap("n", "]h", function()
          if vim.wo.diff then
            return "]c"
          end
          vim.schedule(function()
            gs.next_hunk()
          end)
          return "<Ignore>"
        end, "Next hunk")

        bmap("n", "[h", function()
          if vim.wo.diff then
            return "[c"
          end
          vim.schedule(function()
            gs.prev_hunk()
          end)
          return "<Ignore>"
        end, "Prev hunk")

        -- Stage / reset hunks
        bmap("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
        bmap("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
        bmap("v", "<leader>gs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage hunk")
        bmap("v", "<leader>gr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset hunk")
        bmap("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
        bmap("n", "<leader>gR", gs.reset_buffer, "Reset buffer")
        bmap("n", "<leader>gu", gs.undo_stage_hunk, "Undo stage hunk")

        -- Preview
        bmap("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
        bmap("n", "<leader>gb", function()
          gs.blame_line({ full = true })
        end, "Blame line")
        bmap("n", "<leader>gB", gs.toggle_current_line_blame, "Toggle inline blame")

        -- Diff
        bmap("n", "<leader>gd", gs.diffthis, "Diff this")
        bmap("n", "<leader>gD", function()
          gs.diffthis("~")
        end, "Diff this ~")

        -- Text object
        bmap({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
      end,
    },
  },
}
