#!/bin/bash

# Script para probar rápidamente la aplicación Bingo Mágico

echo "🧪 Iniciando prueba rápida de Bingo Mágico..."

# Verificar si Docker está ejecutándose
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker no está ejecutándose. Inicia Docker primero."
    exit 1
fi

# Detener contenedores existentes
echo "🛑 Deteniendo contenedores existentes..."
cd docker && docker-compose down 2>/dev/null

# Construir y ejecutar en modo desarrollo
echo "🔨 Construyendo y ejecutando aplicación..."
docker-compose --profile hot up --build -d

# Esperar a que la aplicación esté lista
echo "⏳ Esperando a que la aplicación esté lista..."
sleep 10

# Verificar si la aplicación está funcionando
echo "🔍 Verificando aplicación..."
if curl -s http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ ¡Aplicación funcionando correctamente!"
    echo "🌐 Accede a: http://localhost:3000"
    echo ""
    echo "📋 Instrucciones de prueba:"
    echo "1. Abre http://localhost:3000 en tu navegador"
    echo "2. Usa el panel de debug para generar un cartón de prueba"
    echo "3. Haz clic en 'Empezar Ronda'"
    echo "4. Prueba marcando números como 'B1', 'I16', etc."
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 