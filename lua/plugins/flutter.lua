-- Configuración para Flutter y Dart
return {
  -- ═══════════════════════════════════════════════════════════
  -- FLUTTER + DART
  -- ═══════════════════════════════════════════════════════════

  -- ═══════════════════════════════════════════════════════════
  -- LSP PARA DART/FLUTTER
  -- ═══════════════════════════════════════════════════════════
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dartls = {
          cmd = { "dart", "language-server", "--protocol=lsp" },
          filetypes = { "dart" },
          init_options = {
            onlyAnalyzeProjectsWithOpenFiles = false,
            suggestFromUnimportedLibraries = true,
            closingLabels = true,
            outline = true,
            flutterOutline = true,
          },
          settings = {
            dart = {
              completeFunctionCalls = true,
              showTodos = true,
            },
          },
        },
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- TREESITTER PARA DART
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "dart",
      })
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- PLUGIN DE FLUTTER (Flutter Tools)
  -- ═══════════════════════════════════════════════════════════
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim", -- UI mejorada para selects
    },
    opts = {
      ui = {
        border = "rounded",
        notification_style = "native",
      },
      decorations = {
        statusline = {
          app_version = true,
          device = true,
        },
      },
      debugger = {
        enabled = false,
        run_via_dap = false,
      },
      widget_guides = {
        enabled = true, -- Guías para widgets
      },
      closing_tags = {
        highlight = "Comment", -- Resalta closing tags
        prefix = "// ",
        enabled = true,
      },
      dev_log = {
        enabled = true,
        open_cmd = "tabedit", -- Abrir logs en nueva pestaña
      },
      lsp = {
        color = {
          enabled = true, -- Colores inline
          background = false,
          foreground = false,
          virtual_text = true,
          virtual_text_str = "■",
        },
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
        },
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- ATAJOS DE TECLADO PARA FLUTTER
  -- ═══════════════════════════════════════════════════════════
  {
    "akinsho/flutter-tools.nvim",
    keys = {
      { "<leader>Fs", "<cmd>FlutterRun<cr>", desc = "Flutter: Run" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Flutter: Quit" },
      { "<leader>Fr", "<cmd>FlutterReload<cr>", desc = "Flutter: Hot Reload" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", desc = "Flutter: Hot Restart" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Flutter: Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Flutter: Emulators" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Flutter: Toggle Outline" },
      { "<leader>Fc", "<cmd>FlutterCopyProfilerUrl<cr>", desc = "Flutter: Copy Profiler URL" },
      { "<leader>Fl", "<cmd>FlutterLspRestart<cr>", desc = "Flutter: Restart LSP" },

      -- Comandos útiles de Dart/Flutter
      { "<leader>Fp", "<cmd>FlutterPubGet<cr>", desc = "Flutter: Pub Get" },
      { "<leader>Ft", function()
        require("lazyvim.util").terminal("flutter test", { border = "rounded" })
      end, desc = "Flutter: Run Tests" },
      { "<leader>Fb", function()
        require("lazyvim.util").terminal("flutter build apk", { border = "rounded" })
      end, desc = "Flutter: Build APK" },

      -- Buscar widgets
      { "<leader>fw", function()
        require("telescope.builtin").find_files({
          prompt_title = "Find Flutter Widgets",
          find_command = { "fd", "-e", "dart", "widget" },
        })
      end, desc = "Find Flutter Widgets" },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- SNIPPETS PARA FLUTTER
  -- ═══════════════════════════════════════════════════════════
  {
    "L3MON4D3/LuaSnip",
    opts = function(_, opts)
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      ls.add_snippets("dart", {
        -- StatelessWidget
        s("stless", {
          t("class "), i(1, "MyWidget"), t(" extends StatelessWidget {"),
          t({ "", "  const " }), i(2, "MyWidget"), t("({Key? key}) : super(key: key);"),
          t({ "", "", "  @override" }),
          t({ "", "  Widget build(BuildContext context) {" }),
          t({ "", "    return " }), i(0, "Container()"), t(";"),
          t({ "", "  }" }),
          t({ "", "}" }),
        }),
        -- StatefulWidget
        s("stful", {
          t("class "), i(1, "MyWidget"), t(" extends StatefulWidget {"),
          t({ "", "  const " }), i(2, "MyWidget"), t("({Key? key}) : super(key: key);"),
          t({ "", "", "  @override" }),
          t({ "", "  State<" }), i(3, "MyWidget"), t("> createState() => _"), i(4, "MyWidget"), t("State();"),
          t({ "", "}" }),
          t({ "", "", "class _" }), i(5, "MyWidget"), t("State extends State<"), i(6, "MyWidget"), t("> {"),
          t({ "", "  @override" }),
          t({ "", "  Widget build(BuildContext context) {" }),
          t({ "", "    return " }), i(0, "Container()"), t(";"),
          t({ "", "  }" }),
          t({ "", "}" }),
        }),
      })

      return opts
    end,
  },
}
