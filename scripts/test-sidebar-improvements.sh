#!/bin/bash

# Script para probar las mejoras del sidebar y eliminación de cartones

echo "🧪 Probando mejoras del sidebar y eliminación de cartones..."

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
    echo "📋 Pruebas específicas para las mejoras:"
    echo ""
    echo "1. 🎯 SIDEBAR OCULTABLE:"
    echo "   - En desktop: Busca el botón de toggle en el sidebar"
    echo "   - Haz clic para ocultar/mostrar el sidebar"
    echo "   - Verifica que el contenido se ajusta"
    echo "   - En móvil: Verifica que el overlay funciona"
    echo ""
    echo "2. 🗑️ ELIMINAR CARTÓN ACTUAL:"
    echo "   - Ve a 'Gestión de Cartones'"
    echo "   - Agrega varios cartones (al menos 3)"
    echo "   - Selecciona un cartón que no sea el primero"
    echo "   - Haz clic en 'Eliminar Actual'"
    echo "   - Verifica que se elimina correctamente"
    echo "   - Verifica que el índice actual se ajusta"
    echo ""
    echo "3. 🔢 MARCADO DESPUÉS DE ELIMINAR:"
    echo "   - Marca algunos números en los cartones"
    echo "   - Elimina un cartón del medio"
    echo "   - Verifica que los números marcados se mantienen correctamente"
    echo "   - Verifica que no hay errores en la visualización"
    echo ""
    echo "4. 📱 RESPONSIVE DESIGN:"
    echo "   - Redimensiona la ventana del navegador"
    echo "   - Verifica que el sidebar se adapta"
    echo "   - Prueba en diferentes tamaños de pantalla"
    echo ""
    echo "5. 🎮 FUNCIONALIDAD COMPLETA:"
    echo "   - Navega entre todas las secciones"
    echo "   - Verifica que el sidebar funciona en todas"
    echo "   - Prueba agregar/eliminar cartones"
    echo "   - Verifica que el juego funciona correctamente"
    echo ""
    echo "🎯 Mejoras implementadas:"
    echo "- ✅ Sidebar ocultable en desktop"
    echo "- ✅ Botón de toggle visible"
    echo "- ✅ Eliminación de cartón actual funcional"
    echo "- ✅ Reindexación correcta de números marcados"
    echo "- ✅ Header con información de sección"
    echo "- ✅ Diseño responsive mejorado"
    echo "- ✅ Funcionalidad completa preservada"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 