#!/bin/bash

# Script para ejecutar Bingo Mágico en modo producción con Docker

echo "🎯 Iniciando Bingo Mágico en modo producción..."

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

# Construir y ejecutar en modo producción
echo "🔨 Construyendo imagen de producción..."
cd docker && docker-compose --profile prod up --build -d

echo "✅ Bingo Mágico está ejecutándose en: http://localhost:8080"
echo "🚀 Modo producción activado"
echo "📊 Para ver logs: cd docker && docker-compose --profile prod logs -f"
echo "⏹️  Para detener: cd docker && docker-compose --profile prod down" 