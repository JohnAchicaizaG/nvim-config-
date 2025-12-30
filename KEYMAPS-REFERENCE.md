# 🎯 Referencia Rápida de Atajos - Multi-Stack

## 🅰️ ANGULAR

### Navegación
- `<leader>ac` - Rotar entre .ts → .html → .scss del componente
- `<leader>fC` - Buscar componentes (Telescope)
- `<leader>fS` - Buscar servicios (Telescope)

### Generar archivos (Angular CLI)
- `<leader>anc` - Crear nuevo componente
- `<leader>ans` - Crear nuevo servicio
- `<leader>anm` - Crear nuevo módulo

### Ejecutar
- `<leader>ars` - ng serve
- `<leader>art` - ng test
- `<leader>arb` - ng build

---

## ⚛️ REACT NATIVE + EXPO

### Expo Commands
- `<leader>es` - Expo start
- `<leader>ei` - Expo run iOS
- `<leader>ea` - Expo run Android
- `<leader>ew` - Expo run Web
- `<leader>ec` - Expo start (clear cache)

### Navegación
- `<leader>fc` - Buscar componentes React

### Snippets disponibles (escribe y presiona Tab)
- `rfc` → React Function Component
- `rfce` → React Function Component Export
- `rnf` → React Native FlatList
- `rnss` → React Native StyleSheet

---

## 🦋 FLUTTER + DART

### Control de Flutter
- `<leader>Fs` - Flutter Run
- `<leader>Fq` - Flutter Quit
- `<leader>Fr` - Hot Reload
- `<leader>FR` - Hot Restart
- `<leader>Fd` - Ver dispositivos disponibles
- `<leader>Fe` - Ver emuladores
- `<leader>Fo` - Toggle outline (vista de widgets)

### Desarrollo
- `<leader>Fp` - Flutter pub get
- `<leader>Ft` - Flutter test
- `<leader>Fb` - Flutter build APK
- `<leader>Fl` - Reiniciar LSP de Flutter

### Navegación
- `<leader>fw` - Buscar widgets

### Snippets disponibles
- `stless` → StatelessWidget
- `stful` → StatefulWidget

---

## 🟣 .NET 9 (C#)

### Comandos dotnet
- `<leader>dr` - dotnet run
- `<leader>db` - dotnet build
- `<leader>dt` - dotnet test
- `<leader>dw` - dotnet watch run
- `<leader>dc` - dotnet clean
- `<leader>dp` - dotnet restore

### Generar archivos
- `<leader>dnc` - Crear nueva clase
- `<leader>dni` - Crear nueva interface

### Navegación
- `<leader>fcs` - Buscar archivos C#

### Snippets disponibles
- `class` → Clase pública
- `interface` → Interface pública
- `ctor` → Constructor
- `prop` → Propiedad con get/set
- `async` → Método async Task

---

## 🔧 ATAJOS GENERALES (todos los lenguajes)

### LSP (autocompletado y navegación)
- `gd` - Go to definition
- `gr` - Find references
- `K` - Hover documentation
- `<leader>ca` - Code actions
- `<leader>rn` - Rename symbol
- `]d` / `[d` - Siguiente/anterior diagnóstico

### Navegación
- `<leader>ff` - Buscar archivos
- `<leader>fg` - Buscar texto (grep)
- `<leader>fb` - Buscar buffers
- `<leader>fh` - Buscar ayuda
- `<leader>/` - Buscar en archivo actual

### Edición
- `Ctrl+s` - Guardar
- `Ctrl+a` - Seleccionar todo
- `<leader>y` - Copiar a clipboard sistema
- `J/K` (modo Visual) - Mover líneas arriba/abajo

### Ventanas
- `<leader>|` - Split vertical
- `<leader>-` - Split horizontal
- `Ctrl+h/j/k/l` - Navegar entre splits

### Terminal
- `<leader>tf` - Terminal flotante
- `Esc Esc` - Salir del modo terminal

### Git
- `<leader>gg` - LazyGit
- `<leader>gd` - Diffview
- `]h` / `[h` - Siguiente/anterior hunk

### Explorador de archivos
- `<leader>e` - Toggle Neo-tree
- `a` - Crear archivo (en Neo-tree)
- `d` - Eliminar (en Neo-tree)
- `r` - Renombrar (en Neo-tree)

---

## 💡 TIPS

1. **Which-Key**: Presiona `<leader>` (ESPACIO) y espera para ver todos los atajos
2. **Ver todos los keymaps**: `:Telescope keymaps`
3. **LSP Info**: `:LspInfo` para ver qué LSP está activo
4. **Mason**: `:Mason` para ver/instalar herramientas
5. **Lazy**: `:Lazy` para gestionar plugins

---

## 📝 NOTAS

- `<leader>` = ESPACIO
- Todos los snippets se activan con Tab
- Los comandos de terminal abren ventanas flotantes
- Usa `:checkhealth` para verificar que todo funciona
