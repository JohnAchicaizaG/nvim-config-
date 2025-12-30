-- Smear Cursor - Efecto visual animado para el cursor
return {
  {
    "sphamba/smear-cursor.nvim",
    event = "VeryLazy",
    opts = {
      -- Configuración del smear cursor
      cursor_color = "#d3cdc3",

      -- Configuración del efecto
      stiffness = 0.8,              -- Rigidez (0.0 - 1.0, más alto = más rápido)
      trailing_stiffness = 0.5,     -- Rigidez del rastro
      distance_stop_animating = 0.1, -- Distancia mínima para animar
      hide_target_hack = false,      -- Ocultar cursor objetivo
    },
  },
}
