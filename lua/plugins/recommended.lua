-- Recomendaciones de plugins y extras para LazyVim
return {
  -- ═══════════════════════════════════════════════════════════
  -- EXTRAS DE LAZYVIM (Configuraciones pre-hechas)
  -- ═══════════════════════════════════════════════════════════

  -- 🌐 Lenguajes de programación
  { import = "lazyvim.plugins.extras.lang.typescript" }, -- JavaScript/TypeScript completo
  { import = "lazyvim.plugins.extras.lang.json" },       -- JSON con schemas
  { import = "lazyvim.plugins.extras.lang.python" },     -- Python con pyright
  { import = "lazyvim.plugins.extras.lang.tailwind" },   -- Tailwind CSS (si usas)
  { import = "lazyvim.plugins.extras.lang.markdown" },   -- Markdown mejorado
  { import = "lazyvim.plugins.extras.lang.go" },         -- Go (si usas)
  { import = "lazyvim.plugins.extras.lang.rust" },       -- Rust (si usas)

  -- 🛠️ Herramientas de desarrollo
  { import = "lazyvim.plugins.extras.formatting.prettier" }, -- Prettier para formatear
  { import = "lazyvim.plugins.extras.linting.eslint" },      -- ESLint integrado
  { import = "lazyvim.plugins.extras.editor.mini-files" },   -- Explorador de archivos mejorado

  -- 🎨 UI/UX mejorado
  -- { import = "lazyvim.plugins.extras.ui.alpha" },        -- Pantalla de inicio (comentado por conflictos)
  { import = "lazyvim.plugins.extras.ui.mini-indentscope" }, -- Guías de indentación

  -- 🔧 Utilidades
  { import = "lazyvim.plugins.extras.util.mini-hipatterns" }, -- Resalta colores (#fff, rgb(), etc)
  -- GitHub Copilot se instala como plugin separado (ver más abajo)

  -- ═══════════════════════════════════════════════════════════
  -- PLUGINS ADICIONALES RECOMENDADOS
  -- ═══════════════════════════════════════════════════════════

  -- 🎨 Tema Catppuccin (muy popular y bonito)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = false,
    },
  },

  -- Activar el tema Catppuccin
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },

  -- 📝 Auto-pares mejorado
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  -- 🌈 Colorea los pares de paréntesis/brackets
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "BufReadPost",
  },

  -- 📌 Mejor navegación con f/F/t/T
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    },
  },

  -- 💡 Muestra colores inline (#fff, rgb(255,0,0), etc)
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
      user_default_options = {
        tailwind = true,
      },
    },
  },

  -- 🔍 Telescope extensions útiles
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
    keys = {
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Find Help" },
      { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Find Keymaps" },
    },
  },

  -- 📊 Vista de estructura del código
  {
    "stevearc/aerial.nvim",
    cmd = "AerialToggle",
    keys = {
      { "<leader>a", "<cmd>AerialToggle<cr>", desc = "Toggle Aerial (Outline)" },
    },
    opts = {
      layout = {
        max_width = { 40, 0.2 },
        width = nil,
        min_width = 30,
      },
    },
  },

  -- 🎯 Comentarios mejorados con TODO, FIXME, etc.
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- 🚀 Mejor experiencia de git
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
      { "<leader>gh", "<cmd>DiffviewFileHistory<cr>", desc = "File History" },
    },
  },

  -- 🤖 GitHub Copilot (opcional - necesitas cuenta de GitHub Copilot)
  -- Descomenta las siguientes líneas si tienes GitHub Copilot:
  -- {
  --   "zbirenbaum/copilot.lua",
  --   cmd = "Copilot",
  --   event = "InsertEnter",
  --   opts = {
  --     suggestion = {
  --       enabled = true,
  --       auto_trigger = true,
  --       keymap = {
  --         accept = "<Tab>",
  --         next = "<M-]>",
  --         prev = "<M-[>",
  --       },
  --     },
  --   },
  -- },
}
