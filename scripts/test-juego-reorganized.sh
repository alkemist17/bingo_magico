#!/bin/bash

# Script para probar la sección Jugar Bingo reorganizada

echo "🧪 Probando sección Jugar Bingo reorganizada..."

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
    echo "📋 Pruebas específicas para Jugar Bingo reorganizado:"
    echo ""
    echo "1. 🎯 NAVEGAR A JUGAR BINGO:"
    echo "   - Haz clic en '🎮 Jugar Bingo' en el sidebar"
    echo "   - Verifica que aparece la nueva organización"
    echo ""
    echo "2. ✏️ CONFIGURAR CARTÓN (Paso 1):"
    echo "   - Verifica que aparece primero 'Configurar Cartón'"
    echo "   - Prueba configurar un cartón con OCR o manual"
    echo "   - Verifica que funciona correctamente"
    echo ""
    echo "3. 🔢 MARCAR NÚMEROS (Paso 2):"
    echo "   - Busca la sección 'Marcar Números'"
    echo "   - Prueba marcar números como 'B12', 'G47', etc."
    echo "   - Verifica que el input funciona correctamente"
    echo ""
    echo "4. 📝 NÚMEROS ANUNCIADOS (Paso 3):"
    echo "   - Después de marcar números, verifica que aparecen en 'Números Anunciados'"
    echo "   - Verifica que se muestran como badges"
    echo ""
    echo "5. 🎯 TODOS LOS CARTONES (Paso 4):"
    echo "   - Busca la sección 'Todos los Cartones'"
    echo "   - Verifica que se muestran todos los cartones en grid"
    echo "   - Prueba cambiar entre cartones con los botones"
    echo "   - Verifica que se resalta el cartón actual"
    echo "   - Verifica que se muestran los números marcados en verde"
    echo "   - Verifica que se muestran las estadísticas de cada cartón"
    echo ""
    echo "6. ➕ PROBAR CON MÚLTIPLES CARTONES:"
    echo "   - Ve a 'Gestión de Cartones' y agrega más cartones"
    echo "   - Vuelve a 'Jugar Bingo'"
    echo "   - Verifica que se muestran todos los cartones"
    echo "   - Marca números y verifica que se marcan en todos los activos"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ Organización lógica: Configurar → Marcar → Ver"
    echo "- ✅ Vista de todos los cartones en grid"
    echo "- ✅ Navegación entre cartones"
    echo "- ✅ Marcado visual en todos los cartones"
    echo "- ✅ Estadísticas por cartón"
    echo "- ✅ Diseño responsive"
    echo "- ✅ Funcionalidad completa"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 