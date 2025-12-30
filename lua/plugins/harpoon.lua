-- Harpoon - Navegación rápida entre archivos favoritos
return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup({
        settings = {
          save_on_toggle = true,
          sync_on_ui_close = true,
          key = function()
            return vim.loop.cwd()
          end,
        },
      })
    end,
    keys = {
      -- Añadir archivo actual a Harpoon
      {
        "<leader>ha",
        function()
          require("harpoon"):list():add()
          vim.notify("📌 Archivo añadido a Harpoon", vim.log.levels.INFO)
        end,
        desc = "Harpoon: Add file",
      },

      -- Abrir menú de Harpoon
      {
        "<leader>hh",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Harpoon: Toggle menu",
      },

      -- Saltar a archivos marcados con Ctrl+número
      {
        "<C-1>",
        function()
          require("harpoon"):list():select(1)
        end,
        desc = "Harpoon: File 1",
      },
      {
        "<C-2>",
        function()
          require("harpoon"):list():select(2)
        end,
        desc = "Harpoon: File 2",
      },
      {
        "<C-3>",
        function()
          require("harpoon"):list():select(3)
        end,
        desc = "Harpoon: File 3",
      },
      {
        "<C-4>",
        function()
          require("harpoon"):list():select(4)
        end,
        desc = "Harpoon: File 4",
      },
      {
        "<C-5>",
        function()
          require("harpoon"):list():select(5)
        end,
        desc = "Harpoon: File 5",
      },

      -- Navegar con next/prev
      {
        "<C-S-P>",
        function()
          require("harpoon"):list():prev()
        end,
        desc = "Harpoon: Previous file",
      },
      {
        "<C-S-N>",
        function()
          require("harpoon"):list():next()
        end,
        desc = "Harpoon: Next file",
      },
    },
  },
}
