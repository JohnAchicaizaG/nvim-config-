-- Gruvbox Material - Tema retro cálido y agradable a la vista
return {
  {
    "sainnhe/gruvbox-material",
    lazy = false,    -- Cargar inmediatamente, no lazy
    priority = 1000, -- Cargar antes que otros plugins para evitar parpadeos
    config = function()
      -- ═══════════════════════════════════════════════════════════
      -- CONFIGURACIÓN DE GRUVBOX MATERIAL
      -- ═══════════════════════════════════════════════════════════

      -- Contraste del fondo: 'hard', 'medium', 'soft'
      vim.g.gruvbox_material_background = "medium"

      -- Paleta de colores: 'material', 'mix', 'original'
      vim.g.gruvbox_material_foreground = "material"

      -- Habilitar cursiva (para comentarios y keywords)
      vim.g.gruvbox_material_enable_italic = true

      -- Habilitar negrita
      vim.g.gruvbox_material_enable_bold = true

      -- Fondo transparente: 0 = sólido, 1 = transparente, 2 = parcial
      vim.g.gruvbox_material_transparent_background = 0

      -- UI más oscura (sidebar, statusline, etc): 0 = igual que bg, 1 = más oscura
      vim.g.gruvbox_material_ui_contrast = "high"

      -- Mejor rendimiento (carga más rápido)
      vim.g.gruvbox_material_better_performance = 1

      -- Cursor en modo visual más visible
      vim.g.gruvbox_material_visual = "reverse"

      -- Estilo de línea actual: 'bold', 'underline', 'italic', 'reverse'
      vim.g.gruvbox_material_current_word = "bold"

      -- ═══════════════════════════════════════════════════════════
      -- APLICAR COLORSCHEME
      -- ═══════════════════════════════════════════════════════════
      vim.cmd.colorscheme("gruvbox-material")
    end,
  },
}
