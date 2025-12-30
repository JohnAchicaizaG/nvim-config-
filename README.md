# 💻 Mi Configuración de Neovim

Mi configuración personalizada de [LazyVim](https://github.com/LazyVim/LazyVim) optimizada para desarrollo Full Stack, con soporte especial para React Native, TypeScript, Angular, .NET y más.

## ✨ Características Principales

- 🎨 **Tema**: Gruvbox Material (colores cálidos y agradables)
- 🌠 **Cursor animado**: Smear cursor con efecto de arrastre
- 📱 **React Native/Expo**: LSP, snippets y comandos integrados
- 🔧 **TypeScript LSP**: Diagnósticos en vivo, auto-import, refactoring
- 🤖 **GitHub Copilot**: Autocompletado con IA
- 🎯 **Atajos personalizados**: Inspirados en VSCode para transición fácil

---

## 📦 Plugins Instalados

### 🎨 UI y Apariencia
- **gruvbox-material** - Tema retro cálido con contraste configurable
- **smear-cursor.nvim** - Efecto de cursor animado suave
- **bufferline** - Pestañas elegantes para buffers
- **lualine** - Barra de estado personalizada
- **neo-tree** - Explorador de archivos visual

### 🚀 Desarrollo
- **nvim-lspconfig** - Language Server Protocol
  - TypeScript/JavaScript (tsserver)
  - Python (pyright)
  - Lua (lua-language-server)
  - C# (omnisharp)
- **nvim-cmp** - Autocompletado inteligente
- **nvim-treesitter** - Syntax highlighting mejorado
- **trouble.nvim** - Lista de errores y diagnósticos
- **telescope.nvim** - Búsqueda fuzzy de archivos

### 📱 React Native / Expo
- **vscode-es7-javascript-react-snippets** - Snippets de React
- Comandos integrados de Expo (start, ios, android, web)
- Auto-import de componentes
- Soporte para JSX/TSX

### 🔧 Frameworks Específicos
- **Angular** - Soporte completo con snippets y templates
- **.NET/C#** - Omnisharp LSP configurado
- **Flutter** - Soporte para desarrollo móvil

### 🛠️ Utilidades
- **gitsigns** - Indicadores de Git en el margen
- **harpoon** - Navegación rápida entre archivos marcados
- **undo-tree** - Historial visual de cambios
- **copilot.lua** - GitHub Copilot integrado
- **copilot-chat** - Chat con Copilot en Neovim

---

## ⌨️ Atajos de Teclado Personalizados

### LSP (Code Intelligence)
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>ca` | Normal/Visual | Code Action (auto-import, quick fix) |
| `<leader>cr` | Normal | Rename symbol |
| `K` | Normal | Hover documentation |
| `gd` | Normal | Go to Definition |
| `gr` | Normal | Go to References |
| `]d` | Normal | Next diagnostic/error |
| `[d` | Normal | Previous diagnostic/error |

### Navegación y Búsqueda
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>ff` | Normal | Find files (fuzzy search) |
| `<leader>sg` | Normal | Search in files (grep) |
| `<leader>fc` | Normal | Find React components |
| `<leader>xx` | Normal | Ver todos los errores (Trouble) |

### Edición Rápida
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<C-s>` | Normal/Insert | Guardar archivo |
| `<C-a>` | Normal | Seleccionar todo |
| `J` | Visual | Mover líneas abajo |
| `K` | Visual | Mover líneas arriba |

### Ventanas y Splits
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>\|` | Normal | Split vertical |
| `<leader>-` | Normal | Split horizontal |
| `<C-h/j/k/l>` | Normal | Navegar entre ventanas |

### Terminal
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<C-_>` | Normal | Toggle terminal #1 |
| `2<C-_>` | Normal | Toggle terminal #2 |
| `<leader>tf` | Normal | Terminal flotante |
| `<Esc><Esc>` | Terminal | Salir del modo terminal |

### React Native / Expo
| Atajo | Modo | Descripción |
|-------|------|-------------|
| `<leader>es` | Normal | Expo start |
| `<leader>ei` | Normal | Expo start --ios |
| `<leader>ea` | Normal | Expo start --android |
| `<leader>ew` | Normal | Expo start --web |
| `<leader>ec` | Normal | Expo start --clear |

---

## 📥 Instalación

### Requisitos
- Neovim >= 0.9.0
- Git
- Node.js (para LSP de TypeScript)
- [Nerd Font](https://www.nerdfonts.com/) (para iconos)

### Instalar desde cero

```bash
# 1. Hacer backup de configuración anterior (si existe)
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup

# 2. Clonar esta configuración
git clone https://github.com/JohnAchicaizaG/nvim-config-.git ~/.config/nvim

# 3. Abrir Neovim (instalará plugins automáticamente)
nvim

# 4. Esperar a que LazyVim instale todos los plugins (~2-3 min)
# 5. Cerrar y reabrir Neovim
:qa
nvim
```

### Actualizar configuración

```bash
cd ~/.config/nvim
git pull
```

---

## 📁 Estructura de Archivos

```
~/.config/nvim/
├── init.lua                    # Punto de entrada, carga LazyVim
├── lua/
│   ├── config/                 # Configuraciones globales
│   │   ├── autocmds.lua       # Auto-comandos
│   │   ├── keymaps.lua        # Atajos de teclado personalizados
│   │   ├── lazy.lua           # Configuración de lazy.nvim
│   │   └── options.lua        # Opciones del editor
│   └── plugins/                # Configuración de plugins
│       ├── gruvbox.lua        # Tema Gruvbox Material
│       ├── smear-cursor.lua   # Cursor animado
│       ├── react-native.lua   # React Native + TypeScript LSP
│       ├── angular.lua        # Soporte Angular
│       ├── dotnet.lua         # Soporte .NET/C#
│       ├── flutter.lua        # Soporte Flutter
│       ├── copilot.lua        # GitHub Copilot
│       ├── gitsigns.lua       # Indicadores Git
│       ├── harpoon.lua        # Navegación rápida
│       ├── trouble.lua        # Lista de errores
│       └── ...
├── lazy-lock.json             # Versiones exactas de plugins
└── stylua.toml                # Configuración del formateador Lua
```

---

## 🎨 Configuración de Gruvbox Material

El tema está configurado con:
- **Contraste**: Medium (configurable: hard, medium, soft)
- **Paleta**: Material (configurable: material, mix, original)
- **Cursiva**: Habilitada (comentarios y keywords)
- **Negrita**: Habilitada
- **UI Contrast**: High (sidebar más oscura)

Para cambiar el contraste, edita `lua/plugins/gruvbox.lua`:
```lua
vim.g.gruvbox_material_background = "medium"  -- hard, medium, soft
```

---

## 🔧 Configuraciones Importantes

### TypeScript LSP
- Auto-import automático al escribir
- Diagnósticos en tiempo real
- Inlay hints habilitados (muestra tipos inline)
- Code actions disponibles con `<leader>ca`

### React Native
- Snippets útiles:
  - `rfc` → React Function Component
  - `rnss` → React Native StyleSheet
  - `rnf` → React Native FlatList
- Comandos de Expo integrados
- Auto-import de componentes React

### Terminal
- Soporte para múltiples terminales numeradas
- Shell configurado: zsh con login
- PATH extendido para incluir npm, cargo, bun, etc.

---

## 🚀 Tips de Uso

### Primer uso
1. Abre un archivo TypeScript/React: `nvim app.tsx`
2. Espera a que el LSP se conecte (~10 seg primera vez)
3. Escribe `<View` y verás el autocompletado con import automático
4. Prueba `<leader>ca` sobre un componente no importado

### Navegación eficiente
- Usa números relativos: `5j` baja 5 líneas, `3k` sube 3
- `gd` para ir a definición, `<C-o>` para volver
- `<leader>ff` para buscar archivos rápidamente
- `<leader>sg` para buscar texto en el proyecto

### Gestión de errores
- `]d` y `[d` para navegar entre errores
- `<leader>xx` para ver lista completa de errores
- `K` sobre un error para ver detalles

---

## 🔄 Sincronizar entre máquinas

**En la máquina actual (después de hacer cambios):**
```bash
cd ~/.config/nvim
git add .
git commit -m "Descripción de los cambios"
git push
```

**En otra máquina:**
```bash
cd ~/.config/nvim
git pull
# Reiniciar Neovim
```

---

## 📚 Recursos

- [LazyVim Documentation](https://lazyvim.github.io/)
- [Neovim Documentation](https://neovim.io/doc/)
- [My LazyVim Keymaps Reference](./KEYMAPS-REFERENCE.md)
- [Vim Movements Cheatsheet](./VIM-MOVEMENTS.md)

---

## 🤝 Créditos

Basado en [LazyVim](https://github.com/LazyVim/LazyVim) por [@folke](https://github.com/folke)

---

## 📝 Notas

- Esta configuración está optimizada para desarrollo Full Stack
- Los plugins se actualizan automáticamente con `:Lazy sync`
- Para problemas con LSP, usar `:LspInfo` y `:LspRestart`
- El tema Gruvbox Material se carga automáticamente al iniciar
