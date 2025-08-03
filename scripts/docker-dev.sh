#!/bin/bash

# Script para ejecutar Bingo Mágico en modo desarrollo con Docker

echo "🎯 Iniciando Bingo Mágico en modo desarrollo..."

# Verificar si Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker no está instalado. Por favor, instala Docker primero."
    exit 1
fi

# Verificar si Docker Compose está instalado
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose no está instalado. Por favor, instala Docker Compose primero."
    exit 1
fi

# Construir y ejecutar en modo desarrollo
echo "🔨 Construyendo imagen de desarrollo..."
cd docker && docker-compose --profile hot up --build

echo "✅ Bingo Mágico está ejecutándose en: http://localhost:3000"
echo "🔄 Hot reload está habilitado - los cambios se reflejarán automáticamente"
echo "⏹️  Presiona Ctrl+C para detener" 