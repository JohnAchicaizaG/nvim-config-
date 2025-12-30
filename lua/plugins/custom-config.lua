-- Configuraciones personalizadas y mejoras
return {
  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURAR MASON (instalador automático de LSPs)
  -- ═══════════════════════════════════════════════════════════
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Formatters
        "prettier",       -- JS/TS/HTML/CSS/JSON formatter
        "stylua",         -- Lua formatter
        "shfmt",          -- Shell formatter
        "black",          -- Python formatter

        -- Linters
        "eslint_d",       -- ESLint daemon (más rápido)
        "shellcheck",     -- Shell script linter
        "markdownlint",   -- Markdown linter

        -- Language Servers (LSP)
        "typescript-language-server", -- JavaScript/TypeScript
        "pyright",        -- Python
        "lua-language-server", -- Lua
        "tailwindcss-language-server", -- Tailwind CSS
        "json-lsp",       -- JSON
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- MEJORAR TELESCOPE (buscador fuzzy)
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-telescope/telescope.nvim",
    opts = {
      defaults = {
        prompt_prefix = "🔍 ",
        selection_caret = "➜ ",
        layout_strategy = "horizontal",
        layout_config = {
          horizontal = {
            preview_width = 0.55,
            results_width = 0.8,
          },
          width = 0.87,
          height = 0.80,
          preview_cutoff = 120,
        },
        file_ignore_patterns = {
          "node_modules",
          ".git/",
          "dist/",
          "build/",
          ".next/",
          "__pycache__/",
          "*.pyc",
        },
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURAR TREESITTER (syntax highlighting)
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- Web development
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "json",
        "yaml",

        -- Backend
        "python",
        "go",
        "rust",
        "lua",

        -- Otros
        "bash",
        "markdown",
        "markdown_inline",
        "vim",
        "regex",
        "dockerfile",
        "gitignore",
      },
      highlight = { enable = true },
      indent = { enable = true },
      incremental_selection = { enable = true },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- PERSONALIZAR NEO-TREE (explorador de archivos)
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,  -- Mostrar archivos ocultos
          hide_gitignored = false, -- Mostrar archivos gitignored
          hide_by_name = {
            "node_modules",
            ".git",
            ".DS_Store",
          },
        },
        follow_current_file = {
          enabled = true, -- Selecciona automáticamente el archivo actual
        },
      },
      window = {
        width = 35,
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- MEJORAR AUTOCOMPLETADO (nvim-cmp)
  -- ═══════════════════════════════════════════════════════════
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-emoji",      -- Autocompletado de emojis 😄
      "hrsh7th/cmp-nvim-lsp",   -- LSP
      "hrsh7th/cmp-buffer",     -- Buffer actual
      "hrsh7th/cmp-path",       -- Rutas de archivos
    },
    opts = function(_, opts)
      local cmp = require("cmp")

      -- Añadir emoji source
      table.insert(opts.sources, { name = "emoji" })

      -- Mejorar la configuración de completion
      opts.experimental = {
        ghost_text = true, -- Muestra el texto sugerido en gris
      }

      -- Configurar teclas
      opts.mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
      })

      return opts
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- MEJORAR LUALINE (barra de estado)
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Mostrar ubicación del archivo
      opts.sections = opts.sections or {}
      opts.sections.lualine_c = {
        {
          "filename",
          path = 1, -- 0 = solo nombre, 1 = ruta relativa, 2 = ruta absoluta
        },
      }
      return opts
    end,
  },
}
