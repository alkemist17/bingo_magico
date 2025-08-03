# 🐳 Docker Configuration - Bingo Mágico

Esta carpeta contiene toda la configuración de Docker para la aplicación Bingo Mágico.

## 📁 Archivos

- **`Dockerfile`**: Imagen de producción optimizada con Node.js serve
- **`Dockerfile.dev`**: Imagen de desarrollo con hot reload
- **`docker-compose.yml`**: Configuración de servicios con perfiles
- **`.dockerignore`**: Archivos a excluir del build de Docker

## 🚀 Uso Rápido

### Desarrollo
```bash
# Desde la raíz del proyecto
cd docker && docker-compose --profile hot up --build

# O usar el script
../scripts/docker-dev.sh
```

### Producción
```bash
# Desde la raíz del proyecto
cd docker && docker-compose --profile prod up --build

# O usar el script
../scripts/docker-prod.sh
```

## 🔧 Configuración

### Contexto de Build
Los Dockerfiles usan `context: ..` para acceder a los archivos del proyecto desde la carpeta docker.

### Puertos
- **Desarrollo**: 3000
- **Producción**: 8080

### Volúmenes
- **Desarrollo**: Monta el código fuente para hot reload
- **Producción**: Solo archivos construidos

## 📝 Notas

- La aplicación de producción usa `serve` para servir archivos estáticos
- El desarrollo incluye hot reload automático
- Los perfiles permiten ejecutar diferentes configuraciones 