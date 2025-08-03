#!/bin/bash

# Script para probar el movimiento de configuración de cartón a gestión

echo "🔧 Probando movimiento de configuración de cartón..."

# Verificar si Docker está ejecutándose
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker no está ejecutando. Inicia Docker primero."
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
    echo "🔧 VERIFICACIÓN DE NUEVA ESTRUCTURA:"
    echo ""
    echo "1. 📋 GESTIÓN DE CARTONES (NUEVA UBICACIÓN):"
    echo "   - Ve a '📋 Gestión de Cartones'"
    echo "   - Debe mostrar las siguientes secciones:"
    echo "     • Gestión de cartones existentes"
    echo "     • 📸 Crear Cartón con OCR"
    echo "     • ✏️ Configurar Cartón Manualmente"
    echo ""
    echo "2. 🎮 JUGAR BINGO (SIMPLIFICADO):"
    echo "   - Ve a '🎮 Jugar Bingo'"
    echo "   - Debe mostrar solo:"
    echo "     • 🔢 Marcar Números"
    echo "     • 📝 Números Anunciados (si hay)"
    echo "     • 🎯 Todos los Cartones"
    echo "   - NO debe mostrar configuración de cartón"
    echo ""
    echo "3. 🧪 PRUEBAS ESPECÍFICAS:"
    echo ""
    echo "   A) CONFIGURACIÓN MANUAL EN GESTIÓN:"
    echo "      - Ve a '📋 Gestión de Cartones'"
    echo "      - Busca '✏️ Configurar Cartón Manualmente'"
    echo "      - Edita algunos números"
    echo "      - Haz clic en '✅ Aplicar al Cartón Actual'"
    echo "      - Verifica que se aplica al cartón seleccionado"
    echo ""
    echo "   B) CREAR NUEVO CARTÓN DESDE CONFIGURACIÓN:"
    echo "      - En configuración manual, edita números"
    echo "      - Haz clic en '➕ Crear Nuevo Cartón'"
    echo "      - Verifica que se crea y selecciona automáticamente"
    echo ""
    echo "   C) FLUJO DE TRABAJO COMPLETO:"
    echo "      1. Gestión → Crear cartón (OCR o manual)"
    echo "      2. Jugar Bingo → Marcar números"
    echo "      3. Ver todos los cartones"
    echo ""
    echo "4. ✅ FUNCIONALIDADES QUE DEBEN FUNCIONAR:"
    echo ""
    echo "   A) EN GESTIÓN DE CARTONES:"
    echo "      - Agregar cartón con nombre"
    echo "      - Editar nombres de cartones"
    echo "      - Eliminar cartones"
    echo "      - Seleccionar cartón actual"
    echo "      - OCR para crear cartón"
    echo "      - Configuración manual de cartón"
    echo "      - Aplicar configuración al actual"
    echo "      - Crear nuevo desde configuración"
    echo ""
    echo "   B) EN JUGAR BINGO:"
    echo "      - Marcar números anunciados"
    echo "      - Ver números anunciados"
    echo "      - Ver todos los cartones"
    echo "      - Cambiar entre cartones"
    echo "      - Detección de victoria"
    echo ""
    echo "5. 🎯 VERIFICACIONES DE ESTRUCTURA:"
    echo ""
    echo "   ✅ GESTIÓN DE CARTONES:"
    echo "   - Contiene toda la funcionalidad de creación/edición"
    echo "   - OCR y configuración manual en la misma sección"
    echo "   - Lógica clara de gestión de cartones"
    echo ""
    echo "   ✅ JUGAR BINGO:"
    echo "   - Solo funcionalidad de juego"
    echo "   - Sin configuración de cartones"
    echo "   - Flujo simplificado y enfocado"
    echo ""
    echo "6. 📊 LOGS ESPERADOS:"
    echo ""
    echo "   ✅ LOGS DE CONFIGURACIÓN:"
    echo "   - '✅ Configuración aplicada al cartón: [nombre]'"
    echo "   - '✅ Nuevo cartón creado desde configuración'"
    echo "   - '✅ Cartón creado desde OCR'"
    echo ""
    echo "7. 🎯 VERIFICACIONES FINALES:"
    echo ""
    echo "   ✅ ESTRUCTURA CORRECTA:"
    echo "   - Configuración en Gestión de Cartones"
    echo "   - Juego simplificado en Jugar Bingo"
    echo "   - Separación clara de responsabilidades"
    echo ""
    echo "   ✅ FLUJO DE TRABAJO:"
    echo "   1. Gestión → Crear/editar cartones"
    echo "   2. Jugar → Marcar números y jugar"
    echo "   3. Controles → Configurar juego"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
    echo ""
    echo "💡 CONSEJO: Verifica que la configuración manual esté en Gestión y no en Jugar Bingo"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 