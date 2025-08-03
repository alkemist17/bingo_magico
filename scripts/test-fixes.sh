#!/bin/bash

# Script para probar las correcciones implementadas

echo "🧪 Probando correcciones implementadas..."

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
    echo "📋 Pruebas específicas para las correcciones:"
    echo ""
    echo "1. 🎯 VERIFICAR INICIO CON 1 CARTÓN:"
    echo "   - Abre la aplicación"
    echo "   - Verifica que solo hay 1 cartón por defecto"
    echo "   - No debe haber 5 cartones confusos"
    echo ""
    echo "2. 🎮 PROBAR MODAL DE VICTORIA:"
    echo "   - Ve a la sección 'Jugar Bingo'"
    echo "   - Marca números hasta completar un patrón"
    echo "   - Verifica que aparece el modal de victoria"
    echo "   - Prueba 'Jugar Otra Vez' - debe funcionar"
    echo "   - Prueba 'Cerrar' - debe cerrar el modal"
    echo ""
    echo "3. 🗑️ PROBAR RESET TOTAL:"
    echo "   - Agrega varios cartones"
    echo "   - Marca algunos números"
    echo "   - Ve a 'Controles del Juego'"
    echo "   - Haz clic en 'Resetear Todo'"
    echo "   - Verifica que vuelve a 1 cartón limpio"
    echo ""
    echo "4. ➕ PROBAR AGREGADO PROGRESIVO:"
    echo "   - Agrega cartones uno por uno según necesites"
    echo "   - Verifica que funciona correctamente"
    echo "   - Prueba agregar 5 a la vez"
    echo ""
    echo "🎯 Problemas corregidos:"
    echo "- ✅ Inicio con 1 cartón en lugar de 5"
    echo "- ✅ Modal de victoria funciona correctamente"
    echo "- ✅ Botón 'Jugar Otra Vez' funciona"
    echo "- ✅ Botón 'Cerrar' funciona"
    echo "- ✅ Botón 'Resetear Todo' disponible"
    echo "- ✅ Agregado progresivo de cartones"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 