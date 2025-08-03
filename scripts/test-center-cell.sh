#!/bin/bash

# Script para probar la funcionalidad de celda central vacía

echo "🧪 Probando funcionalidad de celda central vacía..."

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
sleep 15

# Verificar si la aplicación está funcionando
echo "🔍 Verificando aplicación..."
if curl -s http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ ¡Aplicación funcionando correctamente!"
    echo "🌐 Accede a: http://localhost:3000"
    echo ""
    echo "📋 Pruebas específicas para celda central:"
    echo "1. Abre http://localhost:3000 en tu navegador"
    echo "2. Observa que la celda central (N, fila 3) está vacía"
    echo "3. Verifica que el panel de debug muestra 'Cartón válido: Sí'"
    echo "4. Haz clic en 'Empezar Ronda' - debería funcionar"
    echo "5. Prueba marcando números como 'B1', 'I16', 'G46', etc."
    echo "6. La celda central vacía no debería interferir con el juego"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ Celda central (2,2) puede estar vacía"
    echo "- ✅ Validación permite cartón con celda central vacía"
    echo "- ✅ Botón 'Empezar Ronda' funciona con celda central vacía"
    echo "- ✅ Marcado de números funciona correctamente"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 