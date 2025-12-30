-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- ═══════════════════════════════════════════════════════════
-- APARIENCIA
-- ═══════════════════════════════════════════════════════════

opt.relativenumber = true        -- Números de línea relativos (útil para movimientos)
opt.number = true                -- Mostrar número de línea actual
opt.cursorline = true            -- Resaltar línea actual
opt.termguicolors = true         -- Colores RGB verdaderos
opt.signcolumn = "yes"           -- Siempre mostrar columna de signos (evita saltos)
opt.colorcolumn = "100"          -- Línea guía en columna 100

-- ═══════════════════════════════════════════════════════════
-- EDICIÓN
-- ═══════════════════════════════════════════════════════════

opt.tabstop = 2                  -- Número de espacios por TAB
opt.shiftwidth = 2               -- Tamaño de indentación
opt.expandtab = true             -- Convertir TABs en espacios
opt.smartindent = true           -- Indentación inteligente
opt.wrap = false                 -- No envolver líneas largas

-- ═══════════════════════════════════════════════════════════
-- BÚSQUEDA
-- ═══════════════════════════════════════════════════════════

opt.ignorecase = true            -- Ignorar mayúsculas al buscar
opt.smartcase = true             -- Sensitive si incluyes mayúsculas
opt.hlsearch = true              -- Resaltar resultados de búsqueda
opt.incsearch = true             -- Búsqueda incremental

-- ═══════════════════════════════════════════════════════════
-- PERFORMANCE
-- ═══════════════════════════════════════════════════════════

opt.updatetime = 250             -- Tiempo para guardar swap file (ms)
opt.timeoutlen = 300             -- Tiempo de espera para secuencias (ms)
opt.undofile = true              -- Persistir historial de deshacer
opt.swapfile = false             -- No usar archivos swap
opt.backup = false               -- No crear backups

-- ═══════════════════════════════════════════════════════════
-- SPLITS Y VENTANAS
-- ═══════════════════════════════════════════════════════════

opt.splitright = true            -- Abrir splits verticales a la derecha
opt.splitbelow = true            -- Abrir splits horizontales abajo

-- ═══════════════════════════════════════════════════════════
-- SCROLL Y NAVEGACIÓN
-- ═══════════════════════════════════════════════════════════

opt.scrolloff = 8                -- Mantener 8 líneas arriba/abajo del cursor
opt.sidescrolloff = 8            -- Mantener 8 columnas a los lados del cursor

-- ═══════════════════════════════════════════════════════════
-- COMPLETADO
-- ═══════════════════════════════════════════════════════════

opt.completeopt = "menu,menuone,noselect" -- Mejor experiencia de autocompletado
opt.pumheight = 10               -- Altura máxima del popup de completado

-- ═══════════════════════════════════════════════════════════
-- CLIPBOARD
-- ═══════════════════════════════════════════════════════════

opt.clipboard = "unnamedplus"    -- Usar clipboard del sistema por defecto

-- ═══════════════════════════════════════════════════════════
-- SHELL Y TERMINAL
-- ═══════════════════════════════════════════════════════════

-- Usar zsh como shell y cargar como login shell (carga .zshrc)
vim.o.shell = "/bin/zsh"
vim.o.shellcmdflag = "-c"

-- Para terminales interactivas (carga tu configuración completa)
vim.env.SHELL = "/bin/zsh"

-- Añadir directorios comunes al PATH (incluye donde suele estar claude)
local home = os.getenv("HOME")
vim.env.PATH = vim.env.PATH
  .. ":/opt/homebrew/bin"           -- Homebrew (Apple Silicon)
  .. ":/usr/local/bin"               -- Homebrew (Intel)
  .. ":" .. home .. "/.local/bin"    -- Local binaries
  .. ":" .. home .. "/.npm-global/bin" -- npm global
  .. ":" .. home .. "/.cargo/bin"    -- Rust/Cargo
  .. ":" .. home .. "/.bun/bin"      -- Bun package manager
  .. ":" .. home .. "/.nvm/versions/node/v22.20.0/bin" -- Node (tu versión actual)
