-- GitHub Copilot Chat - Conversaciones con Copilot
return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "canary",
    dependencies = {
      { "zbirenbaum/copilot.lua" },
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      debug = false,
      show_help = "yes",
      prompts = {
        Explain = "Explica cómo funciona este código paso por paso.",
        Review = "Revisa el siguiente código y proporciona sugerencias de mejora.",
        Tests = "Genera tests unitarios para este código.",
        Refactor = "Refactoriza este código para mejorar su claridad y legibilidad.",
        FixCode = "Por favor arregla los siguientes errores en el código.",
        BetterNamings = "Sugiere mejores nombres para las variables y funciones.",
        Documentation = "Genera documentación para este código.",
        SwaggerApiDocs = "Genera documentación Swagger para esta API.",
        SwaggerJsDocs = "Escribe documentación JSDoc para esta función.",
        Summarize = "Resume el siguiente texto.",
        Spelling = "Corrige errores ortográficos en el siguiente texto.",
        Wording = "Mejora la redacción del siguiente texto.",
        Concise = "Reescribe el siguiente texto de forma más concisa.",
      },
      auto_follow_cursor = true,
      show_user_selection = true,
      mappings = {
        complete = {
          detail = "Use @<Tab> or /<Tab> for options.",
          insert = "<Tab>",
        },
        close = {
          normal = "q",
          insert = "<C-c>",
        },
        reset = {
          normal = "<C-r>",
          insert = "<C-r>",
        },
        submit_prompt = {
          normal = "<CR>",
          insert = "<C-s>",
        },
        accept_diff = {
          normal = "<C-y>",
          insert = "<C-y>",
        },
        yank_diff = {
          normal = "gy",
        },
        show_diff = {
          normal = "gd",
        },
        show_system_prompt = {
          normal = "gp",
        },
        show_user_selection = {
          normal = "gs",
        },
      },
    },
    config = function(_, opts)
      local chat = require("CopilotChat")
      local select = require("CopilotChat.select")

      -- Configuraciones personalizadas
      opts.question_header = "## User "
      opts.answer_header = "## Copilot "
      opts.error_header = "## Error "
      opts.separator = " " -- Separator to use in chat

      opts.selection = function(source)
        return select.visual(source) or select.buffer(source)
      end

      chat.setup(opts)

      -- Restaurar chat al reabrir
      vim.api.nvim_create_autocmd("BufEnter", {
        pattern = "copilot-*",
        callback = function()
          vim.opt_local.relativenumber = true
          vim.opt_local.number = true
        end,
      })

      -- Comando para añadir archivos al contexto sin abrirlos visualmente
      vim.api.nvim_create_user_command("CopilotChatAddFile", function(opts)
        local file = opts.args
        if file ~= "" then
          vim.cmd("badd " .. file)
          vim.notify("Archivo añadido al contexto: " .. file, vim.log.levels.INFO)
        end
      end, { nargs = 1, complete = "file" })

      -- Comando para añadir múltiples archivos con patrón
      vim.api.nvim_create_user_command("CopilotChatAddFiles", function(opts)
        local pattern = opts.args
        local files = vim.fn.glob(pattern, false, true)
        for _, file in ipairs(files) do
          vim.cmd("badd " .. file)
        end
        vim.notify(#files .. " archivos añadidos al contexto", vim.log.levels.INFO)
      end, { nargs = 1, complete = "file" })
    end,
    keys = {
      -- Abrir chat
      {
        "<leader>cc",
        function()
          require("CopilotChat").toggle()
        end,
        desc = "Copilot Chat - Toggle",
        mode = { "n", "v" },
      },
      {
        "<leader>cq",
        function()
          local input = vim.fn.input("Quick Chat: ")
          if input ~= "" then
            require("CopilotChat").ask(input)
          end
        end,
        desc = "Copilot Chat - Quick question",
        mode = { "n", "v" },
      },

      -- Prompts predefinidos
      {
        "<leader>ce",
        function()
          require("CopilotChat").ask("Explica este código", { selection = require("CopilotChat.select").visual })
        end,
        desc = "Copilot Chat - Explain code",
        mode = "v",
      },
      {
        "<leader>cr",
        function()
          require("CopilotChat").ask("Revisa este código", { selection = require("CopilotChat.select").visual })
        end,
        desc = "Copilot Chat - Review code",
        mode = "v",
      },
      {
        "<leader>cf",
        function()
          require("CopilotChat").ask("Arregla este código", { selection = require("CopilotChat.select").visual })
        end,
        desc = "Copilot Chat - Fix code",
        mode = "v",
      },
      {
        "<leader>co",
        function()
          require("CopilotChat").ask("Optimiza este código", { selection = require("CopilotChat.select").visual })
        end,
        desc = "Copilot Chat - Optimize code",
        mode = "v",
      },
      {
        "<leader>cd",
        function()
          require("CopilotChat").ask("Genera documentación para este código", {
            selection = require("CopilotChat.select").visual,
          })
        end,
        desc = "Copilot Chat - Document code",
        mode = "v",
      },
      {
        "<leader>cu",
        function()
          require("CopilotChat").ask("Genera tests unitarios para este código", {
            selection = require("CopilotChat.select").visual,
          })
        end,
        desc = "Copilot Chat - Generate tests",
        mode = "v",
      },
    },
  },
}
