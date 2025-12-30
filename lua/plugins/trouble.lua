-- Trouble - Lista mejorada de diagnósticos, referencias, quickfix
return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {
      auto_close = false,
      auto_open = false,
      auto_preview = true,
      auto_fold = false,
      use_diagnostic_signs = true,
      action_keys = {
        close = "q",
        cancel = "<esc>",
        refresh = "r",
        jump = { "<cr>", "<tab>" },
        open_split = { "<c-x>" },
        open_vsplit = { "<c-v>" },
        open_tab = { "<c-t>" },
        jump_close = { "o" },
        toggle_mode = "m",
        toggle_preview = "P",
        hover = "K",
        preview = "p",
        close_folds = { "zM", "zm" },
        open_folds = { "zR", "zr" },
        toggle_fold = { "zA", "za" },
        previous = "k",
        next = "j",
      },
    },
    keys = {
      -- Lista de diagnósticos
      {
        "<leader>xx",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Trouble: Diagnostics",
      },
      {
        "<leader>xX",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Trouble: Buffer Diagnostics",
      },

      -- Símbolos y LSP
      {
        "<leader>xs",
        "<cmd>Trouble symbols toggle focus=false<cr>",
        desc = "Trouble: Symbols",
      },
      {
        "<leader>xl",
        "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
        desc = "Trouble: LSP Definitions / References",
      },

      -- Quickfix y Location list
      {
        "<leader>xq",
        "<cmd>Trouble qflist toggle<cr>",
        desc = "Trouble: Quickfix",
      },
      {
        "<leader>xL",
        "<cmd>Trouble loclist toggle<cr>",
        desc = "Trouble: Location List",
      },

      -- Navegación rápida
      {
        "[x",
        function()
          require("trouble").next({ skip_groups = true, jump = true })
        end,
        desc = "Trouble: Next",
      },
      {
        "]x",
        function()
          require("trouble").prev({ skip_groups = true, jump = true })
        end,
        desc = "Trouble: Previous",
      },
    },
  },
}
