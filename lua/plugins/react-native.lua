-- Configuración para React Native + Expo
return {
  -- ═══════════════════════════════════════════════════════════
  -- REACT NATIVE + EXPO
  -- ═══════════════════════════════════════════════════════════

  -- Extra de React de LazyVim
  { import = "lazyvim.plugins.extras.lang.typescript" },

  -- ═══════════════════════════════════════════════════════════
  -- LSP Y HERRAMIENTAS
  -- ═══════════════════════════════════════════════════════════
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "typescript-language-server",
        "eslint_d",
        "prettier",
        "tailwindcss-language-server", -- Para NativeWind si usas
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- TREESITTER
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "javascript",
        "typescript",
        "tsx",
        "jsx",
        "json",
      })
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- PLUGINS ESPECÍFICOS PARA REACT NATIVE
  -- ═══════════════════════════════════════════════════════════

  -- Auto-close de tags JSX
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {
      filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
      },
    },
  },

  -- Mejores snippets para React
  {
    "dsznajder/vscode-es7-javascript-react-snippets",
    build = "yarn install --frozen-lockfile && yarn compile",
    ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  },

  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURAR LSP Y DIAGNÓSTICOS
  -- ═══════════════════════════════════════════════════════════
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Configuración de diagnósticos (errores en vivo)
      diagnostics = {
        underline = true,
        update_in_insert = false,
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
        },
        severity_sort = true,
      },
      -- Habilitar inlay hints (ayudas visuales de tipos)
      inlay_hints = {
        enabled = true,
        exclude = {},
      },
      -- Code lenses (deshabilitado por defecto)
      codelens = {
        enabled = false,
      },
      -- Folding con LSP
      folds = {
        enabled = true,
      },
      -- Configurar TypeScript LSP
      servers = {
        tsserver = {},
      },
    },
    init = function()
      -- Comandos de Expo
      vim.keymap.set("n", "<leader>es", function()
        require("lazyvim.util").terminal("npx expo start", { border = "rounded" })
      end, { desc = "Expo: Start" })

      vim.keymap.set("n", "<leader>ei", function()
        require("lazyvim.util").terminal("npx expo start --ios", { border = "rounded" })
      end, { desc = "Expo: Run iOS" })

      vim.keymap.set("n", "<leader>ea", function()
        require("lazyvim.util").terminal("npx expo start --android", { border = "rounded" })
      end, { desc = "Expo: Run Android" })

      vim.keymap.set("n", "<leader>ew", function()
        require("lazyvim.util").terminal("npx expo start --web", { border = "rounded" })
      end, { desc = "Expo: Run Web" })

      vim.keymap.set("n", "<leader>ec", function()
        require("lazyvim.util").terminal("npx expo start --clear", { border = "rounded" })
      end, { desc = "Expo: Clear cache & start" })

      -- Buscar componentes React
      vim.keymap.set("n", "<leader>fc", function()
        require("telescope.builtin").find_files({
          prompt_title = "Find React Components",
          find_command = { "fd", "-e", "tsx", "-e", "jsx" },
        })
      end, { desc = "Find React Components" })

      -- Snippets útiles están disponibles automáticamente:
      -- rfc → React Function Component
      -- rfce → React Function Component Export
      -- rnf → React Native FlatList
      -- rnss → React Native StyleSheet
    end,
  },
}
