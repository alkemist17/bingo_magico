#!/bin/bash

# Script para probar la funcionalidad del sidebar

echo "🧪 Probando funcionalidad del sidebar..."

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
    echo "📋 Pruebas específicas para el sidebar:"
    echo "1. Abre http://localhost:3000 en tu navegador"
    echo "2. Observa el sidebar lateral izquierdo"
    echo "3. Verifica las 3 secciones principales:"
    echo "   - 📋 Gestión de Cartones"
    echo "   - 🎮 Jugar Bingo"
    echo "   - ⚙️ Controles del Juego"
    echo "4. Prueba la navegación entre secciones"
    echo "5. Verifica la información en tiempo real del sidebar"
    echo "6. Prueba en móvil (responsive design)"
    echo "7. Verifica que el sidebar se colapsa/expande"
    echo ""
    echo "🎯 Características a verificar:"
    echo "- ✅ Sidebar responsive (desktop y móvil)"
    echo "- ✅ Navegación entre secciones"
    echo "- ✅ Información en tiempo real (cartones, estado)"
    echo "- ✅ Colapso/expansión del sidebar"
    echo "- ✅ Overlay en móvil"
    echo "- ✅ Organización clara de funcionalidades"
    echo "- ✅ Diseño moderno y limpio"
    echo ""
    echo "📱 Pruebas móviles:"
    echo "1. Redimensiona la ventana del navegador"
    echo "2. Verifica que el sidebar se adapta"
    echo "3. Prueba el menú hamburguesa en móvil"
    echo "4. Verifica que el overlay funciona"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 