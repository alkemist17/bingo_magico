#!/bin/bash

# Script para probar la funcionalidad de cartones ilimitados

echo "🧪 Probando funcionalidad de cartones ilimitados..."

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
    echo "📋 Pruebas específicas para cartones ilimitados:"
    echo "1. Abre http://localhost:3000 en tu navegador"
    echo "2. Observa el panel 'Gestión de Cartones' en la parte superior"
    echo "3. Verifica que hay 5 cartones por defecto"
    echo "4. Prueba 'Agregar Cartón' para crear cartones individuales"
    echo "5. Prueba 'Agregar 5 Cartones' para crear múltiples a la vez"
    echo "6. Activa/desactiva algunos cartones usando checkboxes"
    echo "7. Prueba 'Limpiar Inactivos' para eliminar cartones desactivados"
    echo "8. Duplica cartones existentes"
    echo "9. Inicia el juego y marca números"
    echo "10. Verifica que los números se marcan en todos los cartones activos"
    echo "11. Prueba con 20+ cartones para verificar rendimiento"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ 5 cartones por defecto"
    echo "- ✅ Agregar cartones individuales sin límite"
    echo "- ✅ Agregar múltiples cartones (5 a la vez)"
    echo "- ✅ Cambio entre cartones con scroll"
    echo "- ✅ Activación/desactivación individual"
    echo "- ✅ Eliminación de cartones inactivos"
    echo "- ✅ Duplicación de cartones"
    echo "- ✅ IDs únicos para cada cartón"
    echo "- ✅ Marcado simultáneo en múltiples cartones"
    echo "- ✅ Victoria en cualquier cartón activo"
    echo "- ✅ Rendimiento con muchos cartones"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 