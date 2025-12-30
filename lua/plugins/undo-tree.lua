-- Plugin para visualizar el árbol de deshacer
return {
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle Undo Tree" },
    },
    config = function()
      -- Configuración de undotree
      vim.g.undotree_WindowLayout = 2
      vim.g.undotree_ShortIndicators = 1
      vim.g.undotree_SetFocusWhenToggle = 1

      -- Mostrar diff en ventana inferior
      vim.g.undotree_DiffAutoOpen = 1
      vim.g.undotree_DiffpanelHeight = 10

      -- Mostrar cambios relativos al tiempo
      vim.g.undotree_RelativeTimestamp = 1
      vim.g.undotree_HighlightChangedText = 1
    end,
  },
}
