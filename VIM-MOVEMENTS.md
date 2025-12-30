# 🚀 Vim Movements - Guía Rápida

## 📍 MOVIMIENTOS BÁSICOS

### Palabras
```
w     - Siguiente palabra
b     - Palabra anterior
e     - Final de palabra
W/B/E - PALABRA (ignora puntuación)
```

### Líneas
```
0     - Inicio de línea
^     - Primer carácter no-blanco
$     - Final de línea
g_    - Último carácter no-blanco
```

### Vertical
```
10j   - 10 líneas abajo
15k   - 15 líneas arriba
{     - Párrafo anterior
}     - Párrafo siguiente
H     - Top pantalla
M     - Medio pantalla
L     - Bottom pantalla
```

### Archivo
```
gg    - Inicio del archivo
G     - Final del archivo
42G   - Ir a línea 42
:42   - Ir a línea 42
```

## ⚡ MOVIMIENTOS RÁPIDOS

### Buscar en línea
```
f{char}  - Encuentra siguiente {char}
F{char}  - Encuentra anterior {char}
t{char}  - Hasta antes de {char}
T{char}  - Hasta antes (atrás)
;        - Repetir
,        - Repetir (reversa)
```

### Búsqueda
```
/pattern - Buscar
n        - Siguiente
N        - Anterior
*        - Buscar palabra bajo cursor
#        - Buscar (atrás)
```

### Flash (plugin instalado)
```
s{2chars} - Saltar a cualquier lugar visible
            1. Presiona 's'
            2. Escribe 2 caracteres
            3. Presiona letra de etiqueta
```

## 🎯 TEXT OBJECTS (los más útiles)

### Inner (dentro de)
```
ciw   - Change inner word
ci"   - Change dentro de "comillas"
ci'   - Change dentro de 'comillas'
ci(   - Change dentro de (paréntesis)
ci{   - Change dentro de {llaves}
ci[   - Change dentro de [corchetes]
cit   - Change dentro de <tag>HTML</tag>
ciB   - Change dentro de bloque {}
```

### Around (incluye delimitadores)
```
caw   - Change a word (con espacios)
ca"   - Change con "comillas"
ca(   - Change con (paréntesis)
ca{   - Change con {llaves}
cat   - Change con <tag>
```

**Cambia `c` por:**
- `d` para eliminar (delete)
- `y` para copiar (yank)
- `v` para seleccionar (visual)

## 🔥 COMBINACIONES PODEROSAS

### Eliminar
```
dw     - Delete word
d$     - Delete hasta fin de línea
dt.    - Delete hasta antes de punto
df.    - Delete hasta e incluyendo punto
d3w    - Delete 3 palabras
d}     - Delete hasta fin de párrafo
dd     - Delete línea completa
```

### Cambiar (delete + INSERT mode)
```
cw     - Change word
c$     - Change hasta fin
ci"    - Change dentro de comillas
cit    - Change dentro de tag HTML
```

### Copiar
```
yw     - Yank word
y$     - Yank hasta fin
yy     - Yank línea completa
yi{    - Yank dentro de llaves
```

## 📌 MARCAS (bookmarks)

```
m{a-z}  - Crear marca local
m{A-Z}  - Crear marca global (entre archivos)
'{a-z}  - Saltar a marca (línea)
`{a-z}  - Saltar a marca (posición exacta)

Marcas automáticas:
'.      - Última edición
''      - Posición anterior
```

## 🎨 SCROLL

```
Ctrl+d  - Media página abajo
Ctrl+u  - Media página arriba
Ctrl+f  - Página completa adelante
Ctrl+b  - Página completa atrás
zz      - Centrar cursor en pantalla
zt      - Cursor arriba de pantalla
zb      - Cursor abajo de pantalla
```

## 💡 TIPS PRÁCTICOS

### 1. Movimiento + número
```
3w    - Avanzar 3 palabras
5j    - Bajar 5 líneas
2{    - Subir 2 párrafos
```

### 2. Operador + número + movimiento
```
d3w   - Eliminar 3 palabras
c2j   - Cambiar 2 líneas abajo
y4k   - Copiar 4 líneas arriba
```

### 3. Dot command (.)
```
cw nuevo texto <Esc>  - Cambiar palabra
.                      - Repetir cambio en otra palabra
```

### 4. Buscar y reemplazar en selección
```
V     - Seleccionar línea (Visual)
3j    - Extender 3 líneas
:s/old/new/g  - Reemplazar en selección
```

## 🏆 WORKFLOWS COMUNES

### Cambiar palabra bajo cursor
```
ciw nuevo_texto
```

### Eliminar dentro de función
```
va{ → di  (Visual Around braces → Delete Inner)
O simplemente: di{
```

### Navegar entre funciones
```
]]  - Siguiente función
[[  - Función anterior
```

### Ir a definición y volver
```
gd  - Go to definition (LSP)
Ctrl+o  - Volver atrás
Ctrl+i  - Volver adelante
```

### Cambiar contenido de comillas
```
ci" nuevo contenido
```

### Duplicar línea
```
yyp  (yank line, paste)
```

## 🎯 EJERCICIO PRÁCTICO

Practica este código:
```javascript
function calculateTotal(price, tax) {
  const total = price + (price * tax);
  return total;
}
```

Prueba:
1. `gg` - Ir al inicio
2. `f(` - Saltar al paréntesis
3. `ci(` - Cambiar parámetros
4. `j` - Bajar
5. `ci(` - Cambiar el cálculo
6. `*` - Buscar otras ocurrencias de "total"
7. `n` - Siguiente
