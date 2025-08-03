#!/bin/bash

# Script para probar la funcionalidad de múltiples cartones

echo "🧪 Probando funcionalidad de múltiples cartones..."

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
    echo "📋 Pruebas específicas para múltiples cartones:"
    echo "1. Abre http://localhost:3000 en tu navegador"
    echo "2. Observa el panel 'Gestión de Cartones' en la parte superior"
    echo "3. Verifica que hay 5 cartones por defecto"
    echo "4. Prueba cambiar entre cartones usando los botones"
    echo "5. Activa/desactiva cartones usando los checkboxes"
    echo "6. Agrega un nuevo cartón con 'Agregar Cartón'"
    echo "7. Duplica un cartón existente"
    echo "8. Inicia el juego y marca números"
    echo "9. Verifica que los números se marcan en todos los cartones activos"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ 5 cartones por defecto"
    echo "- ✅ Cambio entre cartones"
    echo "- ✅ Activación/desactivación individual"
    echo "- ✅ Agregar nuevos cartones"
    echo "- ✅ Duplicar cartones existentes"
    echo "- ✅ Eliminar cartones (mínimo 1)"
    echo "- ✅ Marcado simultáneo en múltiples cartones"
    echo "- ✅ Victoria en cualquier cartón activo"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 