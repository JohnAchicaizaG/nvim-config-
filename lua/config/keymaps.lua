-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- ═══════════════════════════════════════════════════════════
-- NAVEGACIÓN MEJORADA
-- ═══════════════════════════════════════════════════════════

-- Mover líneas arriba y abajo en modo visual
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Mantener el cursor centrado al hacer scroll
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

-- Buscar y mantener cursor centrado
map("n", "n", "nzzzv", { desc = "Next search result centered" })
map("n", "N", "Nzzzv", { desc = "Previous search result centered" })

-- ═══════════════════════════════════════════════════════════
-- EDICIÓN RÁPIDA
-- ═══════════════════════════════════════════════════════════

-- Guardar con Ctrl+s (modo normal e insert)
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Save file" })
map("i", "<C-s>", "<Esc><cmd>w<cr>a", { desc = "Save file" })

-- Seleccionar todo
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Mejor paste (no sobrescribe el registro)
map("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })

-- Copiar al clipboard del sistema
map("n", "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map("v", "<leader>y", '"+y', { desc = "Yank to system clipboard" })
map("n", "<leader>Y", '"+Y', { desc = "Yank line to system clipboard" })

-- ═══════════════════════════════════════════════════════════
-- GESTIÓN DE VENTANAS
-- ═══════════════════════════════════════════════════════════

-- Dividir ventanas más intuitivo
map("n", "<leader>|", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>-", "<cmd>split<cr>", { desc = "Horizontal split" })

-- Cambiar tamaño de ventanas
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase width" })
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease height" })

-- ═══════════════════════════════════════════════════════════
-- TERMINAL
-- ═══════════════════════════════════════════════════════════

-- Abrir terminal flotante
map("n", "<leader>tf", function()
  require("lazyvim.util").terminal(nil, { border = "rounded", env = { TERM = "xterm-256color" } })
end, { desc = "Terminal (floating)" })

-- Abrir terminal horizontal (abajo) - con login shell
map("n", "<leader>th", "<cmd>split | terminal zsh -l<cr>", { desc = "Terminal (horizontal split)" })

-- Abrir terminal vertical (derecha) - con login shell
map("n", "<leader>tv", "<cmd>vsplit | terminal zsh -l<cr>", { desc = "Terminal (vertical split)" })

-- Salir del modo terminal fácilmente
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Navegar entre ventanas desde modo terminal
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Go to left window" })
map("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Go to below window" })
map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Go to above window" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Go to right window" })

-- ═══════════════════════════════════════════════════════════
-- LSP CODE ACTIONS
-- ═══════════════════════════════════════════════════════════

-- Code Action (como Cmd+. en VSCode)
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
map("v", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })

-- Rename symbol
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Rename" })

-- Show hover documentation
map("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })

-- ═══════════════════════════════════════════════════════════
-- UTILIDADES
-- ═══════════════════════════════════════════════════════════

-- Limpiar búsqueda
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Reemplazar palabra bajo el cursor
map("n", "<leader>rw", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>", { desc = "Replace word under cursor" })

-- Hacer archivo ejecutable
map("n", "<leader>x", "<cmd>!chmod +x %<cr>", { desc = "Make file executable", silent = true })
