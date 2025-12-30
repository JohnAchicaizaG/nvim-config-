-- Configuración para .NET 9 (C#)
return {
  -- ═══════════════════════════════════════════════════════════
  -- .NET 9 (C#)
  -- ═══════════════════════════════════════════════════════════

  -- Extra de C# de LazyVim
  { import = "lazyvim.plugins.extras.lang.omnisharp" },

  -- ═══════════════════════════════════════════════════════════
  -- LSP PARA C#
  -- ═══════════════════════════════════════════════════════════
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "omnisharp",      -- C# Language Server
        "csharpier",      -- C# Formatter
        "netcoredbg",     -- .NET Debugger
      },
    },
  },

  -- ═══════════════════════════════════════════════════════════
  -- TREESITTER PARA C#
  -- ═══════════════════════════════════════════════════════════
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "c_sharp",
      })
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- CONFIGURACIÓN DE OMNISHARP
  -- ═══════════════════════════════════════════════════════════
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        omnisharp = {
          handlers = {
            ["textDocument/definition"] = function(...)
              return require("omnisharp_extended").handler(...)
            end,
          },
          keys = {
            {
              "gd",
              function()
                require("omnisharp_extended").telescope_lsp_definitions()
              end,
              desc = "Goto Definition",
            },
          },
          enable_roslyn_analyzers = true,
          organize_imports_on_format = true,
          enable_import_completion = true,
        },
      },
    },
  },

  -- Plugin para mejorar "Go to Definition" en C#
  {
    "Hoffs/omnisharp-extended-lsp.nvim",
    lazy = true,
  },

  -- ═══════════════════════════════════════════════════════════
  -- ATAJOS DE TECLADO PARA .NET
  -- ═══════════════════════════════════════════════════════════
  {
    "neovim/nvim-lspconfig",
    opts = function()
      -- Comandos de .NET CLI
      vim.keymap.set("n", "<leader>dr", function()
        require("lazyvim.util").terminal("dotnet run", { border = "rounded" })
      end, { desc = ".NET: Run" })

      vim.keymap.set("n", "<leader>db", function()
        require("lazyvim.util").terminal("dotnet build", { border = "rounded" })
      end, { desc = ".NET: Build" })

      vim.keymap.set("n", "<leader>dt", function()
        require("lazyvim.util").terminal("dotnet test", { border = "rounded" })
      end, { desc = ".NET: Test" })

      vim.keymap.set("n", "<leader>dw", function()
        require("lazyvim.util").terminal("dotnet watch run", { border = "rounded" })
      end, { desc = ".NET: Watch & Run" })

      vim.keymap.set("n", "<leader>dc", function()
        require("lazyvim.util").terminal("dotnet clean", { border = "rounded" })
      end, { desc = ".NET: Clean" })

      vim.keymap.set("n", "<leader>dp", function()
        require("lazyvim.util").terminal("dotnet restore", { border = "rounded" })
      end, { desc = ".NET: Restore packages" })

      -- Crear nuevos archivos .NET
      vim.keymap.set("n", "<leader>dnc", function()
        local class_name = vim.fn.input("Class name: ")
        if class_name ~= "" then
          local cmd = string.format("!dotnet new class -n %s", class_name)
          vim.cmd(cmd)
        end
      end, { desc = ".NET: New class" })

      vim.keymap.set("n", "<leader>dni", function()
        local interface_name = vim.fn.input("Interface name: ")
        if interface_name ~= "" then
          local cmd = string.format("!dotnet new interface -n %s", interface_name)
          vim.cmd(cmd)
        end
      end, { desc = ".NET: New interface" })

      -- Buscar archivos C#
      vim.keymap.set("n", "<leader>fcs", function()
        require("telescope.builtin").find_files({
          prompt_title = "Find C# Files",
          find_command = { "fd", "-e", "cs" },
        })
      end, { desc = "Find C# Files" })
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- SNIPPETS PARA C#
  -- ═══════════════════════════════════════════════════════════
  {
    "L3MON4D3/LuaSnip",
    opts = function(_, opts)
      local ls = require("luasnip")
      local s = ls.snippet
      local t = ls.text_node
      local i = ls.insert_node

      ls.add_snippets("cs", {
        -- Class
        s("class", {
          t("public class "), i(1, "MyClass"),
          t({ "", "{" }),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),
        -- Interface
        s("interface", {
          t("public interface "), i(1, "IMyInterface"),
          t({ "", "{" }),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),
        -- Constructor
        s("ctor", {
          t("public "), i(1, "ClassName"), t("("),
          t({ ")", "{" }),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),
        -- Property con getter/setter
        s("prop", {
          t("public "), i(1, "int"), t(" "), i(2, "PropertyName"),
          t(" { get; set; }"),
        }),
        -- Async method
        s("async", {
          t("public async Task"), i(1, "<T>"), t(" "), i(2, "MethodName"), t("()"),
          t({ "", "{" }),
          t({ "", "    " }), i(0),
          t({ "", "}" }),
        }),
      })

      return opts
    end,
  },

  -- ═══════════════════════════════════════════════════════════
  -- FORMATEO AUTOMÁTICO CON CSHARPIER
  -- ═══════════════════════════════════════════════════════════
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        cs = { "csharpier" },
      },
    },
  },
}
