#!/bin/bash

# Script para probar la gestión simplificada de cartones

echo "🧪 Probando gestión simplificada de cartones..."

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
    echo "🎯 GESTIÓN SIMPLIFICADA DE CARTONES:"
    echo ""
    echo "1. 📋 INTERFAZ SIMPLIFICADA:"
    echo "   - Ve a 'Gestión de Cartones'"
    echo "   - Verifica que solo hay 2 botones principales:"
    echo "     ➕ Agregar Cartón"
    echo "     🗑️ Eliminar Actual"
    echo ""
    echo "2. 🧹 FUNCIONES ELIMINADAS:"
    echo "   - ❌ No debe haber botón 'Agregar 5 Cartones'"
    echo "   - ❌ No debe haber botón 'Duplicar Actual'"
    echo "   - ❌ No debe haber botón 'Activar/Desactivar Todos'"
    echo "   - ❌ No debe haber botón 'Limpiar Inactivos'"
    echo "   - ❌ No debe haber checkboxes de activación"
    echo "   - ❌ No debe haber botón 'Duplicar' en cada cartón"
    echo ""
    echo "3. ✅ FUNCIONES MANTENIDAS:"
    echo "   - ✅ Agregar cartón individual"
    echo "   - ✅ Eliminar cartón actual"
    echo "   - ✅ Eliminar cartón específico"
    echo "   - ✅ Seleccionar cartón"
    echo "   - ✅ Ver lista de cartones"
    echo "   - ✅ Indicador de cartón actual"
    echo ""
    echo "4. 📊 ESTADÍSTICAS SIMPLIFICADAS:"
    echo "   - Solo debe mostrar:"
    echo "     • Total de cartones"
    echo "     • Cartón actual"
    echo "   - No debe mostrar:"
    echo "     • Cartones activos/inactivos"
    echo "     • Estado de eliminación"
    echo ""
    echo "5. 🎮 FUNCIONALIDAD BÁSICA:"
    echo ""
    echo "   A) AGREGAR CARTÓN:"
    echo "      - Haz clic en '➕ Agregar Cartón'"
    echo "      - Verifica que se agrega un nuevo cartón"
    echo "      - Verifica que el nombre es 'Cartón X'"
    echo ""
    echo "   B) ELIMINAR CARTÓN:"
    echo "      - Con más de 1 cartón, haz clic en '🗑️ Eliminar Actual'"
    echo "      - Verifica que se elimina el cartón actual"
    echo "      - Verifica que el cartón actual cambia"
    echo ""
    echo "   C) ELIMINAR ESPECÍFICO:"
    echo "      - En la lista, haz clic en 'Eliminar' de cualquier cartón"
    echo "      - Verifica que se elimina ese cartón específico"
    echo ""
    echo "   D) ÚLTIMO CARTÓN:"
    echo "      - Elimina todos excepto 1 cartón"
    echo "      - Verifica que los botones de eliminar estén deshabilitados"
    echo ""
    echo "6. 🎯 VERIFICACIONES FINALES:"
    echo ""
    echo "   ✅ Interfaz limpia y simple"
    echo "   ✅ Solo funciones esenciales"
    echo "   ✅ Botones de eliminar funcionan correctamente"
    echo "   ✅ Botones se deshabilitan cuando corresponde"
    echo "   ✅ No hay funciones innecesarias"
    echo "   ✅ Estadísticas simplificadas"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
    echo ""
    echo "💡 OBJETIVO: Interfaz simple y funcional para gestionar cartones"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 