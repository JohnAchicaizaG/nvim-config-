-- Configuración para desarrollo con Angular
return {
  -- ═══════════════════════════════════════════════════════════
  -- ANGULAR LANGUAGE SERVER Y EXTRAS
  -- ═══════════════════════════════════════════════════════════

  -- Extra de Angular de LazyVim (incluye TypeScript + Angular)
  { import = "lazyvim.plugins.extras.lang.angular" },

  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURACIÓN DE MASON (LSP, formatters, linters)
  -- ═══════════════════════════════════════════════════════════
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "angular-language-server",  -- LSP para Angular
        "typescript-language-server", -- LSP para TypeScript
        "eslint_d",                  -- Linter rápido
        "prettier",                  -- Formatter
        "html-lsp",                  -- LSP para HTML (templates)
        "css-lsp",                   -- LSP para CSS/SCSS
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- TREESITTER (Syntax highlighting mejorado)
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "typescript",
        "tsx",
        "javascript",
        "html",
        "css",
        "scss",
        "json",
        "yaml",
      })
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURACIÓN DEL LSP
  -- ═══════════════════════════════════════════════════════════
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Angular Language Server
        angularls = {
          filetypes = { "typescript", "html", "typescriptreact", "typescript.tsx" },
        },
        -- TypeScript
        ts_ls = {
          -- Configuración específica para proyectos Angular
          init_options = {
            preferences = {
              importModuleSpecifierPreference = "relative",
              importModuleSpecifierEnding = "minimal",
            },
          },
        },
        -- HTML (para templates)
        html = {
          filetypes = { "html", "htmlangular" },
        },
        -- CSS/SCSS
        cssls = {
          filetypes = { "css", "scss", "less" },
        },
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- PLUGINS ADICIONALES ÚTILES PARA ANGULAR
  -- ═══════════════════════════════════════════════════════════

  -- Emmet para HTML rápido (muy útil en templates)
  {
    "mattn/emmet-vim",
    ft = { "html", "css", "scss", "typescript", "typescriptreact" },
    init = function()
      vim.g.user_emmet_leader_key = "<C-z>" -- Ctrl+z seguido de , para expandir
      vim.g.user_emmet_settings = {
        typescript = {
          extends = "html",
        },
        typescriptreact = {
          extends = "html",
        },
      }
    end,
  },

  -- Auto-rename de tags HTML (útil en templates)
  {
    "windwp/nvim-ts-autotag",
    event = "InsertEnter",
    opts = {
      filetypes = {
        "html",
        "typescript",
        "typescriptreact",
        "xml",
      },
    },
  },

  -- Navegación rápida entre component/template/style
  {
    "yioneko/nvim-vtsls",
    lazy = true,
    opts = {},
    config = function(_, opts)
      require("vtsls").config(opts)
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- SNIPPETS PARA ANGULAR
  -- ═══════════════════════════════════════════════════════════
  {
    "L3MON4D3/LuaSnip",
    keys = function()
      return {}
    end,
    opts = function(_, opts)
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      -- Snippets personalizados para Angular
      ls.add_snippets("typescript", {
        -- ng-component
        s("ngcomp", {
          t("@Component({"),
          t({ "", "  selector: '" }), i(1, "app-"), t("',"),
          t({ "", "  templateUrl: './" }), i(2, "component"), t(".component.html',"),
          t({ "", "  styleUrls: ['./" }), i(3, "component"), t(".component.scss']"),
          t({ "", "})" }),
          t({ "", "export class " }), i(4, "Component"), t(" {"),
          t({ "", "  " }), i(0),
          t({ "", "}" }),
        }),
        -- ng-service
        s("ngserv", {
          t("@Injectable({"),
          t({ "", "  providedIn: 'root'" }),
          t({ "", "})" }),
          t({ "", "export class " }), i(1, "Service"), t(" {"),
          t({ "", "  constructor() { }" }),
          t({ "", "  " }), i(0),
          t({ "", "}" }),
        }),
      })

      return opts
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- TELESCOPE PARA ARCHIVOS ANGULAR
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-telescope/telescope.nvim",
    keys = {
      -- Buscar componentes de Angular
      {
        "<leader>fC",
        function()
          require("telescope.builtin").find_files({
            prompt_title = "Find Angular Components",
            find_command = { "fd", "-e", "ts", "-e", "html", "-e", "scss", "component" },
          })
        end,
        desc = "Find Angular Components",
      },
      -- Buscar servicios de Angular
      {
        "<leader>fS",
        function()
          require("telescope.builtin").find_files({
            prompt_title = "Find Angular Services",
            find_command = { "fd", "-e", "ts", "service" },
          })
        end,
        desc = "Find Angular Services",
      },
    },
  },
}
