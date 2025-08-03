#!/bin/bash

# Script para probar los iconos de navegación

echo "🧪 Probando iconos de navegación..."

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
    echo "📋 Pruebas específicas para iconos de navegación:"
    echo ""
    echo "1. 🎯 ICONOS VISIBLES:"
    echo "   - Verifica que cada opción tiene su icono:"
    echo "     📋 Gestión de Cartones"
    echo "     🎮 Jugar Bingo"
    echo "     ⚙️ Controles del Juego"
    echo ""
    echo "2. 🔄 SIDEBAR ABIERTO:"
    echo "   - Con sidebar abierto, verifica que se ven iconos + texto"
    echo "   - Los iconos deben estar alineados a la izquierda"
    echo "   - El texto debe aparecer junto al icono"
    echo ""
    echo "3. 📱 SIDEBAR CERRADO:"
    echo "   - Haz clic en el botón de toggle para cerrar el sidebar"
    echo "   - Verifica que solo se ven los iconos (sin texto)"
    echo "   - Los iconos deben estar centrados"
    echo "   - Debe haber un indicador azul para la sección activa"
    echo ""
    echo "4. 🎯 TOOLTIPS:"
    echo "   - Con sidebar cerrado, pasa el mouse sobre los iconos"
    echo "   - Debe aparecer un tooltip con el nombre de la sección"
    echo ""
    echo "5. 🎮 NAVEGACIÓN:"
    echo "   - Haz clic en cada icono para cambiar de sección"
    echo "   - Verifica que funciona correctamente"
    echo "   - Verifica que el indicador activo cambia"
    echo ""
    echo "6. 📱 RESPONSIVE:"
    echo "   - Redimensiona la ventana del navegador"
    echo "   - Verifica que los iconos se mantienen visibles"
    echo "   - Prueba en diferentes tamaños de pantalla"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ Iconos únicos para cada sección"
    echo "- ✅ Iconos visibles cuando sidebar está cerrado"
    echo "- ✅ Tooltips informativos"
    echo "- ✅ Indicador visual de sección activa"
    echo "- ✅ Navegación funcional"
    echo "- ✅ Diseño responsive"
    echo "- ✅ Transiciones suaves"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 