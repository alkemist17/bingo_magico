# 🐳 Docker - Bingo Mágico

Esta documentación explica cómo usar Docker para ejecutar Bingo Mágico en diferentes entornos.

## 📋 Prerrequisitos

- Docker (versión 20.10 o superior)
- Docker Compose (versión 2.0 o superior)

### Verificar instalación
```bash
docker --version
docker-compose --version
```

## 🚀 Inicio Rápido

### Desarrollo con Hot Reload
```bash
# Iniciar en modo desarrollo
./scripts/docker-dev.sh

# O usar npm
npm run docker:dev
```

### Producción
```bash
# Iniciar en modo producción
./scripts/docker-prod.sh

# O usar npm
npm run docker:prod
```

## 📁 Estructura de Docker

```
bingo_magico/
├── docker/
│   ├── Dockerfile              # Imagen de producción
│   ├── Dockerfile.dev          # Imagen de desarrollo
│   ├── docker-compose.yml      # Configuración de servicios
│   └── .dockerignore          # Archivos a ignorar
├── scripts/
│   ├── docker-dev.sh          # Script de desarrollo
│   └── docker-prod.sh         # Script de producción
└── env.example                # Variables de entorno de ejemplo
```

## 🔧 Configuración

### Variables de Entorno

Copia el archivo de ejemplo y personalízalo:
```bash
cp env.example .env
```

Variables disponibles:
```env
# Configuración de Bingo Mágico
NODE_ENV=development
VITE_APP_TITLE=Bingo Mágico
VITE_APP_DESCRIPTION=Aplicación web para jugar bingo con OCR y entrada manual

# Configuración de Docker
DOCKER_PORT_DEV=3000
DOCKER_PORT_PROD=8080

# Configuración de OCR
TESSERACT_LANG=eng
```

### Puertos

- **Desarrollo**: `http://localhost:3000`
- **Producción**: `http://localhost:8080`

## 🎯 Comandos de Docker

### Desarrollo

```bash
# Iniciar con hot reload
cd docker && docker-compose --profile hot up --build

# Ejecutar en segundo plano
cd docker && docker-compose --profile hot up -d --build

# Ver logs
cd docker && docker-compose --profile hot logs -f

# Detener
cd docker && docker-compose --profile hot down
```

### Producción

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

### Mantenimiento

```bash
# Limpiar contenedores e imágenes
cd docker && docker-compose down --rmi all --volumes --remove-orphans

# Limpiar todo Docker
docker system prune -a

# Ver contenedores activos
docker ps

# Ver logs de un contenedor específico
docker logs <container_id>
```

## 🔄 Scripts de Conveniencia

### Usando npm
```bash
# Desarrollo
npm run docker:dev

# Producción
npm run docker:prod

# Verificar estado
npm run docker:check

# Detener
npm run docker:stop

# Limpiar
npm run docker:clean
```

### Usando scripts directamente
```bash
# Desarrollo
./scripts/docker-dev.sh

# Producción
./scripts/docker-prod.sh
```

## 🏗️ Construcción Manual

### Imagen de Desarrollo
```bash
cd docker && docker build -f Dockerfile.dev -t bingo-magico:dev ..
```

### Imagen de Producción
```bash
cd docker && docker build -f Dockerfile -t bingo-magico:prod ..
```

### Ejecutar contenedor manualmente
```bash
# Desarrollo
docker run -p 3000:3000 -v $(pwd):/app bingo-magico:dev

# Producción
docker run -p 8080:8080 bingo-magico:prod
```

## 🔍 Troubleshooting

### Problemas Comunes

#### Error de xdg-open
```bash
# Error: spawn xdg-open ENOENT
# Solución: Este error es normal en Docker y no afecta la funcionalidad
# La aplicación sigue funcionando correctamente en el navegador
```

#### Puerto ya en uso
```bash
# Ver qué está usando el puerto
lsof -i :3000
lsof -i :8080

# Detener proceso
kill -9 <PID>
```

#### Permisos de Docker
```bash
# Agregar usuario al grupo docker
sudo usermod -aG docker $USER

# Reiniciar sesión
newgrp docker
```

#### Limpiar Docker
```bash
# Eliminar contenedores parados
docker container prune

# Eliminar imágenes no utilizadas
docker image prune

# Eliminar volúmenes no utilizados
docker volume prune

# Limpiar todo
docker system prune -a
```

#### Problemas de memoria
```bash
# Aumentar memoria de Docker (en Docker Desktop)
# Settings > Resources > Memory > 4GB
```

### Logs y Debugging

```bash
# Ver logs en tiempo real
cd docker && docker-compose logs -f

# Ver logs de un servicio específico
cd docker && docker-compose logs -f bingo-magico-hot

# Entrar al contenedor
docker exec -it <container_id> sh

# Ver uso de recursos
docker stats
```

## 🚀 Despliegue

### Despliegue Local
```bash
# Construir y ejecutar en producción
cd docker && docker-compose --profile prod up -d --build

# Verificar estado
cd docker && docker-compose --profile prod ps
```

### Despliegue en Servidor
```bash
# Copiar archivos al servidor
scp -r . user@server:/path/to/bingo-magico

# En el servidor
cd /path/to/bingo-magico
cd docker && docker-compose --profile prod up -d --build
```

### Despliegue con Reverse Proxy
```bash
# Ejemplo con Nginx
server {
    listen 80;
    server_name bingo.example.com;
    
    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 📊 Monitoreo

### Health Check
```bash
# Verificar estado de los contenedores
cd docker && docker-compose ps

# Verificar logs
cd docker && docker-compose logs --tail=50
```

### Métricas
```bash
# Ver uso de recursos
docker stats

# Ver información del sistema
docker system df
```

## 🔒 Seguridad

### Buenas Prácticas
- Usar imágenes oficiales de Node.js y Nginx
- No ejecutar como root en contenedores
- Mantener imágenes actualizadas
- Usar .dockerignore para excluir archivos sensibles
- Configurar variables de entorno apropiadamente

### Configuración de Seguridad
```bash
# Verificar vulnerabilidades
docker scan bingo-magico:prod

# Actualizar imágenes base
docker pull node:18-alpine
```

## 📝 Notas Adicionales

### Optimización de Imágenes
- Usar multi-stage builds
- Minimizar capas de Docker
- Usar .dockerignore apropiadamente
- Optimizar dependencias

### Desarrollo vs Producción
- **Desarrollo**: Hot reload, volúmenes montados, debugging
- **Producción**: Optimizado, Node.js serve, compresión, caché

### Backup y Restore
```bash
# Backup de volúmenes
docker run --rm -v bingo_magico_data:/data -v $(pwd):/backup alpine tar czf /backup/backup.tar.gz -C /data .

# Restore de volúmenes
docker run --rm -v bingo_magico_data:/data -v $(pwd):/backup alpine tar xzf /backup/backup.tar.gz -C /data
```

---

¡Disfruta usando Bingo Mágico con Docker! 🎉 