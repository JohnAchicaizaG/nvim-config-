-- Atajos de teclado específicos para desarrollo con Angular
return {
  {
    "neovim/nvim-lspconfig",
    opts = function()
      local keys = require("lazyvim.plugins.lsp.keymaps").get()

      -- Atajos específicos para Angular
      vim.keymap.set("n", "<leader>ac", function()
        -- Navegar entre component.ts, template.html y styles.scss
        local current_file = vim.fn.expand("%:p")
        local base_name = vim.fn.expand("%:p:r"):gsub("%.component$", "")

        local files = {
          base_name .. ".component.ts",
          base_name .. ".component.html",
          base_name .. ".component.scss",
          base_name .. ".component.css",
        }

        -- Encontrar el siguiente archivo que existe
        local current_idx = 0
        for i, file in ipairs(files) do
          if file == current_file then
            current_idx = i
            break
          end
        end

        -- Rotar al siguiente archivo
        for i = 1, #files do
          local next_idx = (current_idx + i - 1) % #files + 1
          local next_file = files[next_idx]
          if next_file ~= current_file and vim.fn.filereadable(next_file) == 1 then
            vim.cmd("edit " .. next_file)
            return
          end
        end
      end, { desc = "Angular: Cycle component files" })

      -- Crear nuevo componente Angular (básico)
      vim.keymap.set("n", "<leader>anc", function()
        local component_name = vim.fn.input("Component name: ")
        if component_name ~= "" then
          local cmd = string.format("!ng generate component %s", component_name)
          vim.cmd(cmd)
        end
      end, { desc = "Angular: New component" })

      -- Crear nuevo servicio Angular
      vim.keymap.set("n", "<leader>ans", function()
        local service_name = vim.fn.input("Service name: ")
        if service_name ~= "" then
          local cmd = string.format("!ng generate service %s", service_name)
          vim.cmd(cmd)
        end
      end, { desc = "Angular: New service" })

      -- Crear nuevo módulo Angular
      vim.keymap.set("n", "<leader>anm", function()
        local module_name = vim.fn.input("Module name: ")
        if module_name ~= "" then
          local cmd = string.format("!ng generate module %s", module_name)
          vim.cmd(cmd)
        end
      end, { desc = "Angular: New module" })

      -- Ejecutar servidor de desarrollo
      vim.keymap.set("n", "<leader>ars", function()
        require("lazyvim.util").terminal("ng serve", { border = "rounded" })
      end, { desc = "Angular: Run dev server" })

      -- Ejecutar tests
      vim.keymap.set("n", "<leader>art", function()
        require("lazyvim.util").terminal("ng test", { border = "rounded" })
      end, { desc = "Angular: Run tests" })

      -- Ejecutar build
      vim.keymap.set("n", "<leader>arb", function()
        require("lazyvim.util").terminal("ng build", { border = "rounded" })
      end, { desc = "Angular: Build" })

      return keys
    end,
  },
}
