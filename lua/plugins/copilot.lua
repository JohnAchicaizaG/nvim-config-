-- GitHub Copilot - AI pair programmer
return {
  -- Plugin principal de Copilot
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      panel = {
        enabled = true,
        auto_refresh = true,
        keymap = {
          jump_prev = "[[",
          jump_next = "]]",
          accept = "<CR>",
          refresh = "gr",
          open = "<M-CR>", -- Alt/Option + Enter
        },
        layout = {
          position = "bottom",
          ratio = 0.4,
        },
      },
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = "<Tab>",
          accept_word = false,
          accept_line = false,
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      filetypes = {
        yaml = false,
        markdown = false,
        help = false,
        gitcommit = false,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        ["."] = false,
      },
      copilot_node_command = "node",
      server_opts_overrides = {},
    },
    config = function(_, opts)
      -- Añadir función should_attach que siempre retorna true
      opts.should_attach = function()
        return true
      end
      require("copilot").setup(opts)
    end,
  },

  -- Atajos de teclado
  {
    "zbirenbaum/copilot.lua",
    keys = {
      {
        "<leader>cp",
        function()
          require("copilot.panel").open({ position = "bottom", ratio = 0.4 })
        end,
        desc = "Copilot Panel",
      },
      {
        "<leader>ct",
        function()
          require("copilot.suggestion").toggle_auto_trigger()
        end,
        desc = "Copilot Toggle",
      },
    },
  },
}
