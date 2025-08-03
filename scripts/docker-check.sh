#!/bin/bash

# Script para verificar el estado de Bingo Mágico en Docker

echo "🔍 Verificando estado de Bingo Mágico..."

# Verificar si Docker está ejecutándose
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker no está ejecutándose. Inicia Docker primero."
    exit 1
fi

# Verificar contenedores activos
echo "📊 Contenedores activos:"
cd docker && docker-compose ps

# Verificar puertos
echo ""
echo "🌐 Verificando puertos:"

# Verificar puerto 3000 (desarrollo)
if netstat -tuln 2>/dev/null | grep -q ":3000 "; then
    echo "✅ Puerto 3000 (desarrollo) está en uso"
else
    echo "❌ Puerto 3000 (desarrollo) no está en uso"
fi

# Verificar puerto 8080 (producción)
if netstat -tuln 2>/dev/null | grep -q ":8080 "; then
    echo "✅ Puerto 8080 (producción) está en uso"
else
    echo "❌ Puerto 8080 (producción) no está en uso"
fi

# Verificar conectividad
echo ""
echo "🔗 Verificando conectividad:"

# Verificar localhost:3000
if curl -s http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ http://localhost:3000 está accesible"
else
    echo "❌ http://localhost:3000 no está accesible"
fi

# Verificar localhost:8080
if curl -s http://localhost:8080 > /dev/null 2>&1; then
    echo "✅ http://localhost:8080 está accesible"
else
    echo "❌ http://localhost:8080 no está accesible"
fi

echo ""
echo "📝 Para iniciar la aplicación:"
echo "   Desarrollo: ./scripts/docker-dev.sh"
echo "   Producción: ./scripts/docker-prod.sh" 