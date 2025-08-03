# 🎯 Bingo Mágico

Una aplicación web moderna para jugar bingo digital con reconocimiento óptico de caracteres (OCR) y entrada manual de cartones.

## ✨ Características

### 📸 Ingreso de Cartones
- **OCR con Tesseract.js**: Carga una imagen de tu cartón y la aplicación reconocerá automáticamente los números
- **Entrada Manual**: Llena tu cartón manualmente con un formulario interactivo
- **Generación Aleatoria**: Genera cartones aleatorios válidos automáticamente
- **Espacio Libre**: Opción para incluir un espacio libre en el centro del cartón

### 🎮 Modos de Juego
- **Línea Horizontal**: Completa cualquier fila
- **Línea Vertical**: Completa cualquier columna (B, I, N, G, O)
- **Diagonal**: Completa cualquiera de las dos diagonales
- **Letras**: Forma letras específicas en el cartón:
  - **L**: Primera columna + última fila
  - **X**: Ambas diagonales
  - **Z**: Primera fila + diagonal secundaria + última fila
  - **N**: Primera columna + diagonal principal + última columna
- **Cartón Lleno**: Marca todos los números del cartón

### 🎯 Funcionalidades del Juego
- **Marcado Automático**: Los números se marcan automáticamente cuando los anuncias
- **Validación en Tiempo Real**: Verificación instantánea de condiciones de victoria
- **Estadísticas**: Seguimiento de números marcados y anunciados
- **Interfaz Responsive**: Funciona perfectamente en móvil y desktop

## 🚀 Instalación

### Opción 1: Con Docker (Recomendado)

#### Prerrequisitos
- Docker
- Docker Compose

#### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd bingo_magico
   ```

2. **Ejecutar en modo desarrollo (con hot reload)**
   ```bash
   cd docker && docker-compose --profile hot up --build
   ```

3. **O ejecutar en modo producción**
   ```bash
   cd docker && docker-compose --profile prod up --build
   ```

4. **Abrir en el navegador**
   - **Desarrollo**: `http://localhost:3000`
   - **Producción**: `http://localhost:8080`

### Opción 2: Instalación Local

#### Prerrequisitos
- Node.js (versión 16 o superior)
- npm o yarn

#### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd bingo_magico
   ```

2. **Instalar dependencias**
   ```bash
   npm install
   ```

3. **Ejecutar en modo desarrollo**
   ```bash
   npm run dev
   ```

4. **Abrir en el navegador**
   La aplicación se abrirá automáticamente en `http://localhost:3000`

## 🎮 Cómo Jugar

### 1. Navegación Principal
La aplicación está organizada en 3 secciones principales accesibles desde el sidebar lateral:

- **📋 Gestión de Cartones**: Administra múltiples cartones
- **🎮 Jugar Bingo**: Visualiza cartones y marca números
- **⚙️ Controles del Juego**: Configura modos y gestiona partidas

### 2. Gestión de Cartones
La aplicación permite manejar múltiples cartones simultáneamente:

- **1 cartón por defecto**: Se crea automáticamente al iniciar
- **Cartones ilimitados**: Puedes agregar tantos cartones como necesites
- **Selector de cartón actual**: Cambia entre cartones para editarlos
- **Activación individual**: Activa/desactiva cartones para el juego
- **Gestión completa**: Agregar, duplicar, eliminar cartones
- **Agregado masivo**: Agregar 5 cartones a la vez
- **Limpieza automática**: Eliminar cartones inactivos
- **Reset total**: Botón para empezar desde cero rápidamente

### 3. Configurar el Cartón

#### Opción A: Usar OCR
1. Haz clic en la pestaña "📸 OCR"
2. Selecciona una imagen clara de tu cartón de bingo
3. Haz clic en "Procesar Imagen"
4. Revisa y corrige los números reconocidos si es necesario
5. Haz clic en "Aplicar"

#### Opción B: Entrada Manual
1. Haz clic en la pestaña "✏️ Manual"
2. Llena cada celda con los números correspondientes:
   - **B**: 1-15
   - **I**: 16-30
   - **N**: 31-45 (la celda central puede dejarse vacía)
   - **G**: 46-60
   - **O**: 61-75
3. Marca la casilla "Incluir espacio libre" si tu cartón lo tiene
4. Usa "Generar Aleatorio" para crear un cartón válido automáticamente

### 2. Seleccionar Modo de Juego
1. Elige el patrón de victoria deseado en el panel derecho
2. Observa la vista previa del patrón que se muestra
3. Los patrones disponibles incluyen líneas, diagonales, letras y cartón lleno

### 4. Iniciar el Juego
1. Haz clic en "🎮 Empezar Ronda"
2. El cartón se activará y podrás comenzar a marcar números

### 5. Marcar Números
1. Escribe el número anunciado en el campo de entrada
2. Puedes usar formato "B12", "G47" o simplemente "12", "47"
3. Haz clic en "Marcar" o presiona Enter
4. El número se marcará automáticamente en **todos los cartones activos**
5. Los números marcados aparecen en la sección "Números Anunciados"
6. Si tienes espacio libre, puedes marcarlo con el botón especial

### 6. Ver Todos los Cartones
1. En la sección "Todos los Cartones" puedes ver todos tus cartones
2. Cada cartón muestra su estado (Activo/Inactivo) y números marcados
3. Usa los botones para cambiar entre cartones
4. Los números marcados aparecen en verde en todos los cartones
5. Puedes ver las estadísticas de cada cartón

### 7. Ganar
- La aplicación verificará automáticamente si has completado el patrón en **cualquier cartón activo**
- Cuando ganes, aparecerá un modal de celebración con confeti
- Puedes jugar otra vez o cerrar el modal

## 🛠️ Tecnologías Utilizadas

- **Frontend**: Vue 3 con Composition API
- **Estado**: Pinia para gestión de estado
- **Estilos**: TailwindCSS para diseño responsive
- **OCR**: Tesseract.js para reconocimiento de texto
- **Build Tool**: Vite para desarrollo rápido
- **Containerización**: Docker y Docker Compose
- **Servidor Web**: Node.js serve para producción

## 📱 Compatibilidad

- ✅ Chrome (recomendado)
- ✅ Firefox
- ✅ Safari
- ✅ Edge
- ✅ Móviles (iOS/Android)

## 🎨 Características de Diseño

- **Interfaz Moderna**: Diseño limpio y atractivo
- **Responsive**: Se adapta a cualquier tamaño de pantalla
- **Animaciones**: Transiciones suaves y efectos visuales
- **Colores Temáticos**: Paleta de colores específica para bingo
- **Accesibilidad**: Controles intuitivos y fáciles de usar

## 🐳 Docker

### Comandos de Docker

#### Desarrollo con Hot Reload
```bash
# Iniciar en modo desarrollo con hot reload
cd docker && docker-compose --profile hot up --build

# Ejecutar en segundo plano
cd docker && docker-compose --profile hot up -d --build

# Ver logs
cd docker && docker-compose --profile hot logs -f

# Detener
cd docker && docker-compose --profile hot down
```

#### Producción
```bash
# Iniciar en modo producción
cd docker && docker-compose --profile prod up --build

# Ejecutar en segundo plano
cd docker && docker-compose --profile prod up -d --build

# Ver logs
cd docker && docker-compose --profile prod logs -f

# Detener
cd docker && docker-compose --profile prod down
```

#### Limpiar Docker
```bash
# Eliminar contenedores e imágenes
cd docker && docker-compose down --rmi all --volumes --remove-orphans

# Limpiar todo
docker system prune -a
```

### Puertos
- **Desarrollo**: `http://localhost:3000`
- **Producción**: `http://localhost:8080`

### Variables de Entorno
Puedes crear un archivo `.env` para personalizar la configuración:

```env
NODE_ENV=development
VITE_APP_TITLE=Bingo Mágico
```

## 🔧 Personalización

### Colores del Tema
Los colores se pueden personalizar en `tailwind.config.js`:

```javascript
colors: {
  'bingo-blue': '#1e40af',
  'bingo-red': '#dc2626',
  'bingo-green': '#16a34a',
  'bingo-yellow': '#ca8a04',
  'bingo-purple': '#9333ea',
}
```

### Nuevos Modos de Juego
Para agregar nuevos patrones de victoria, modifica el store en `src/stores/bingoStore.js`.

## 🐛 Solución de Problemas

### Error de xdg-open en Docker
Si ves un error como `spawn xdg-open ENOENT`, **no te preocupes**. Este es un error normal en Docker que no afecta la funcionalidad de la aplicación. La aplicación sigue funcionando correctamente y puedes acceder a ella en tu navegador.

### OCR no funciona correctamente
- Asegúrate de que la imagen sea clara y bien iluminada
- Los números deben estar bien contrastados
- Evita imágenes borrosas o con mucho ruido

### La aplicación no carga
- Verifica que Node.js esté instalado correctamente
- Ejecuta `npm install` para instalar dependencias
- Revisa la consola del navegador para errores

### Problemas de rendimiento
- La aplicación funciona mejor en navegadores modernos
- Para mejor rendimiento en móviles, usa Chrome o Safari

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📚 Documentación Adicional

- **[DOCKER.md](DOCKER.md)**: Guía completa de Docker y Docker Compose
- **[EJEMPLO_USO.md](EJEMPLO_USO.md)**: Ejemplos detallados de uso

## 📞 Soporte

Si tienes problemas o preguntas:

1. Revisa la sección de solución de problemas
2. Consulta la documentación de Docker si usas contenedores
3. Busca en los issues existentes
4. Crea un nuevo issue con detalles del problema

---

¡Disfruta jugando Bingo Mágico! 🎉 