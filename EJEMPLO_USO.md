# 🎯 Ejemplo de Uso - Bingo Mágico

## 📋 Guía Paso a Paso

### Paso 1: Gestión de Cartones

La aplicación inicia con **5 cartones por defecto**, pero puedes crear **tantos cartones como necesites**. Antes de configurar, puedes:

1. **Explorar los cartones**:
   - Usa los botones en el panel "Gestión de Cartones" para cambiar entre cartones
   - Cada cartón tiene un nombre único (Cartón 1, Cartón 2, etc.)
   - Con muchos cartones, usa el scroll para navegar

2. **Activar/Desactivar cartones**:
   - Usa los checkboxes para controlar qué cartones participarán en el juego
   - Solo los cartones activos se marcarán cuando anuncien números

3. **Gestionar cartones**:
   - **Agregar individual**: Crea nuevos cartones con "Agregar Cartón"
   - **Agregar masivo**: Crea 5 cartones a la vez con "Agregar 5 Cartones"
   - **Duplicar**: Copia un cartón existente
   - **Eliminar**: Elimina cartones no deseados (siempre queda al menos 1)
   - **Limpiar inactivos**: Elimina automáticamente todos los cartones desactivados

### Paso 2: Configurar el Cartón

#### Opción A: Usar OCR (Recomendado para cartones físicos)

1. **Preparar la imagen**:
   - Toma una foto clara de tu cartón de bingo
   - Asegúrate de que los números sean legibles
   - Evita sombras y reflejos

2. **Cargar la imagen**:
   - Haz clic en la pestaña "📸 OCR"
   - Haz clic en el área de carga de imagen
   - Selecciona tu foto del cartón

3. **Procesar con OCR**:
   - Haz clic en "Procesar Imagen"
   - Espera a que Tesseract.js analice la imagen
   - Revisa los números reconocidos

4. **Corregir errores** (si es necesario):
   - Los números incorrectos aparecerán con borde rojo
   - Edita manualmente los números erróneos
   - Haz clic en "Aplicar" cuando esté correcto

#### Opción B: Entrada Manual

1. **Cambiar a entrada manual**:
   - Haz clic en la pestaña "✏️ Manual"

2. **Llenar el cartón**:
   - Cada columna tiene un rango específico:
     - **B**: 1-15
     - **I**: 16-30
     - **N**: 31-45 (la celda central puede dejarse vacía)
     - **G**: 46-60
     - **O**: 61-75

3. **Agregar espacio libre** (opcional):
   - Marca la casilla "Incluir espacio libre"
   - Se agregará automáticamente en el centro

4. **Generar cartón aleatorio** (opcional):
   - Haz clic en "Generar Aleatorio" para crear un cartón válido

### Paso 2: Seleccionar Modo de Juego

1. **Elegir patrón de victoria**:
   - En el panel derecho, selecciona el modo deseado
   - Observa la vista previa del patrón

2. **Modos disponibles**:
   - **➖ Línea Horizontal**: Completa cualquier fila
   - **➡️ Línea Vertical**: Completa cualquier columna
   - **↘️ Diagonal**: Completa cualquiera de las dos diagonales
   - **L Letra L**: Forma la letra L
   - **X Letra X**: Forma la letra X
   - **Z Letra Z**: Forma la letra Z
   - **N Letra N**: Forma la letra N
   - **🏠 Cartón Lleno**: Marca todo el cartón

### Paso 3: Iniciar el Juego

1. **Verificar cartón**:
   - Asegúrate de que todas las celdas estén llenas
   - El botón "Empezar Ronda" se habilitará automáticamente

2. **Iniciar**:
   - Haz clic en "🎮 Empezar Ronda"
   - El cartón se activará y podrás comenzar

### Paso 4: Jugar

1. **Anunciar números**:
   - Escribe el número en el campo de entrada
   - Puedes usar formato "B12", "G47" o simplemente "12"
   - Haz clic en "Marcar" o presiona Enter

2. **Marcado automático en múltiples cartones**:
   - El número se marcará automáticamente en **todos los cartones activos**
   - Los números marcados aparecen en verde
   - Se registran en la lista de "Números anunciados"
   - Puedes cambiar entre cartones para ver el progreso en cada uno

3. **Espacio libre**:
   - Si tu cartón tiene espacio libre, puedes marcarlo con el botón especial
   - Se marca automáticamente como "FREE"

4. **Marcado manual** (opcional):
   - Puedes hacer clic en cualquier celda para marcarla/desmarcarla manualmente
   - Útil para corregir errores

### Paso 5: Ganar

1. **Detección automática en múltiples cartones**:
   - La aplicación verifica constantemente si has completado el patrón en **cualquier cartón activo**
   - Cuando ganes en cualquier cartón, aparecerá un modal de celebración
   - Puedes verificar el progreso de cada cartón cambiando entre ellos

2. **Modal de victoria**:
   - Muestra confeti animado
   - Indica el patrón completado
   - Muestra estadísticas del juego
   - Opciones para jugar otra vez o cerrar

## 🎮 Ejemplos de Juego

### Ejemplo 1: Línea Horizontal

1. **Configurar cartón** (usar "Generar Aleatorio")
2. **Seleccionar**: "➖ Línea Horizontal"
3. **Iniciar juego**
4. **Anunciar números** hasta completar una fila
5. **¡BINGO!** cuando se complete cualquier fila

### Ejemplo 2: Letra L

1. **Configurar cartón**
2. **Seleccionar**: "L Letra L"
3. **Iniciar juego**
4. **Marcar números** de la primera columna (B)
5. **Marcar números** de la última fila (fila 5)
6. **¡BINGO!** cuando se forme la L

### Ejemplo 3: Cartón Lleno

1. **Configurar cartón**
2. **Seleccionar**: "🏠 Cartón Lleno"
3. **Iniciar juego**
4. **Marcar todos los números** del cartón
5. **¡BINGO!** cuando todo esté marcado

## 💡 Consejos y Trucos

### Para Mejor Experiencia OCR

1. **Iluminación**: Usa buena iluminación al tomar la foto
2. **Ángulo**: Toma la foto desde arriba, no en ángulo
3. **Enfoque**: Asegúrate de que los números estén nítidos
4. **Contraste**: Usa cartones con buen contraste

### Para Juego Más Rápido

1. **Formato de entrada**: Usa "B12" en lugar de solo "12" para ser más específico
2. **Marcado manual**: Usa clics directos en el cartón para marcar rápidamente
3. **Espacio libre**: Marca el espacio libre al inicio si lo tienes

### Para Múltiples Jugadores

1. **Pestañas del navegador**: Abre una pestaña por jugador
2. **Diferentes modos**: Cada jugador puede elegir un modo diferente
3. **Competencia**: Ve quién completa su patrón primero

## 🐛 Solución de Problemas Comunes

### OCR no reconoce números correctamente

**Síntomas**: Números incorrectos o faltantes
**Solución**:
- Toma una nueva foto con mejor iluminación
- Asegúrate de que los números estén bien enfocados
- Edita manualmente los números incorrectos antes de aplicar

### No puedo marcar números

**Síntomas**: Los números no se marcan al anunciarlos
**Solución**:
- Verifica que el juego esté activo (botón "Empezar Ronda")
- Asegúrate de que el número esté en tu cartón
- Revisa el formato de entrada (B12, G47, etc.)

### La aplicación no responde

**Síntomas**: Interfaz lenta o congelada
**Solución**:
- Recarga la página
- Cierra otras pestañas del navegador
- Usa un navegador moderno (Chrome, Firefox, Safari)

## 🎯 Características Avanzadas

### Persistencia de Datos

- Los cartones se guardan automáticamente en el navegador
- Las configuraciones se mantienen entre sesiones
- Puedes cerrar y reabrir la aplicación sin perder progreso

### Responsive Design

- **Desktop**: Vista completa con tres paneles
- **Tablet**: Paneles apilados verticalmente
- **Móvil**: Interfaz optimizada para pantallas pequeñas

### Accesibilidad

- Controles de teclado (Enter para marcar)
- Colores con buen contraste
- Textos descriptivos y claros
- Navegación intuitiva

---

¡Disfruta jugando Bingo Mágico! 🎉 