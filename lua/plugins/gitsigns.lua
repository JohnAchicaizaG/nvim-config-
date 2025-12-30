-- Gitsigns - Integración de Git con indicadores visuales
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },
      signcolumn = true, -- Toggle con `:Gitsigns toggle_signs`
      numhl = false, -- Toggle con `:Gitsigns toggle_numhl`
      linehl = false, -- Toggle con `:Gitsigns toggle_linehl`
      word_diff = false, -- Toggle con `:Gitsigns toggle_word_diff`
      watch_gitdir = {
        follow_files = true,
      },
      attach_to_untracked = true,
      current_line_blame = false, -- Toggle con `:Gitsigns toggle_current_line_blame`
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
        delay = 1000,
        ignore_whitespace = false,
      },
      current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
      sign_priority = 6,
      update_debounce = 100,
      status_formatter = nil,
      max_file_length = 40000,
      preview_config = {
        border = "rounded",
        style = "minimal",
        relative = "cursor",
        row = 0,
        col = 1,
      },
    },
    keys = {
      -- Navegación entre hunks (cambios)
      {
        "]h",
        function()
          if vim.wo.diff then
            return "]c"
          end
          vim.schedule(function()
            require("gitsigns").next_hunk()
          end)
          return "<Ignore>"
        end,
        expr = true,
        desc = "Next Git hunk",
      },
      {
        "[h",
        function()
          if vim.wo.diff then
            return "[c"
          end
          vim.schedule(function()
            require("gitsigns").prev_hunk()
          end)
          return "<Ignore>"
        end,
        expr = true,
        desc = "Previous Git hunk",
      },

      -- Acciones en hunks
      {
        "<leader>gs",
        "<cmd>Gitsigns stage_hunk<CR>",
        mode = { "n", "v" },
        desc = "Git: Stage hunk",
      },
      {
        "<leader>gr",
        "<cmd>Gitsigns reset_hunk<CR>",
        mode = { "n", "v" },
        desc = "Git: Reset hunk",
      },
      {
        "<leader>gS",
        "<cmd>Gitsigns stage_buffer<CR>",
        desc = "Git: Stage buffer",
      },
      {
        "<leader>gu",
        "<cmd>Gitsigns undo_stage_hunk<CR>",
        desc = "Git: Undo stage hunk",
      },
      {
        "<leader>gR",
        "<cmd>Gitsigns reset_buffer<CR>",
        desc = "Git: Reset buffer",
      },

      -- Preview y diff
      {
        "<leader>gp",
        "<cmd>Gitsigns preview_hunk<CR>",
        desc = "Git: Preview hunk",
      },
      {
        "<leader>gd",
        "<cmd>Gitsigns diffthis<CR>",
        desc = "Git: Diff this",
      },
      {
        "<leader>gD",
        function()
          require("gitsigns").diffthis("~")
        end,
        desc = "Git: Diff this ~",
      },

      -- Blame
      {
        "<leader>gb",
        "<cmd>Gitsigns toggle_current_line_blame<CR>",
        desc = "Git: Toggle blame line",
      },
      {
        "<leader>gB",
        function()
          require("gitsigns").blame_line({ full = true })
        end,
        desc = "Git: Blame line (full)",
      },

      -- Text objects (para usar con operadores)
      {
        "ih",
        ":<C-U>Gitsigns select_hunk<CR>",
        mode = { "o", "x" },
        desc = "Git: Select hunk",
      },
    },
  },
}
