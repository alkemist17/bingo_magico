#!/bin/bash

# Script para probar y depurar la eliminación de cartones

echo "🧪 Probando eliminación de cartones..."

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
    echo "🔍 DEPURACIÓN DE ELIMINACIÓN DE CARTONES:"
    echo ""
    echo "1. 📋 ABRIR CONSOLA DEL NAVEGADOR:"
    echo "   - Presiona F12 o Ctrl+Shift+I"
    echo "   - Ve a la pestaña 'Console'"
    echo "   - Los logs aparecerán cuando hagas clic en eliminar"
    echo ""
    echo "2. 🧪 PRUEBAS A REALIZAR:"
    echo ""
    echo "   A) ELIMINAR CARTÓN ACTUAL:"
    echo "      - Ve a 'Gestión de Cartones'"
    echo "      - Haz clic en '🗑️ Eliminar Actual'"
    echo "      - Verifica los logs en la consola"
    echo "      - Verifica que el cartón se elimina"
    echo ""
    echo "   B) ELIMINAR CARTÓN ESPECÍFICO:"
    echo "      - En la lista de cartones, haz clic en 'Eliminar'"
    echo "      - Verifica los logs en la consola"
    echo "      - Verifica que el cartón se elimina"
    echo ""
    echo "   C) INTENTAR ELIMINAR ÚLTIMO CARTÓN:"
    echo "      - Elimina todos los cartones excepto uno"
    echo "      - Intenta eliminar el último"
    echo "      - Verifica que NO se puede eliminar"
    echo ""
    echo "3. 🔍 LOGS A BUSCAR:"
    echo ""
    echo "   ✅ LOGS NORMALES:"
    echo "   - '🔍 removeCurrentCarton llamado'"
    echo "   - '📊 Total de cartones: X'"
    echo "   - '🎯 Índice actual: X'"
    echo "   - '✅ Intentando eliminar cartón actual...'"
    echo "   - '🗑️ Cartón eliminado: [nombre]'"
    echo "   - '✅ Cartón eliminado exitosamente'"
    echo ""
    echo "   ❌ LOGS DE ERROR:"
    echo "   - '❌ No se puede eliminar: solo hay 1 cartón'"
    echo "   - Cualquier error de JavaScript"
    echo ""
    echo "4. 🎯 PROBLEMAS COMUNES:"
    echo ""
    echo "   A) BOTÓN DESHABILITADO:"
    echo "      - Si solo hay 1 cartón, el botón debe estar deshabilitado"
    echo "      - Verifica que el atributo 'disabled' esté presente"
    echo ""
    echo "   B) NO SE ELIMINA:"
    echo "      - Verifica que hay más de 1 cartón"
    echo "      - Verifica que el índice es correcto"
    echo "      - Verifica que no hay errores en la consola"
    echo ""
    echo "   C) ERRORES DE REACTIVIDAD:"
    echo "      - Verifica que la UI se actualiza después de eliminar"
    echo "      - Verifica que el cartón actual cambia correctamente"
    echo ""
    echo "5. 📊 VERIFICACIONES FINALES:"
    echo ""
    echo "   ✅ Después de eliminar un cartón:"
    echo "   - El cartón desaparece de la lista"
    echo "   - El contador de cartones se actualiza"
    echo "   - El cartón actual cambia si era el eliminado"
    echo "   - Los números marcados se mantienen correctos"
    echo "   - No hay errores en la consola"
    echo ""
    echo "🛑 Para detener: cd docker && docker-compose down"
    echo ""
    echo "💡 CONSEJO: Si encuentras problemas, comparte los logs de la consola"
else
    echo "❌ La aplicación no está respondiendo"
    echo "📊 Verificando logs..."
    cd docker && docker-compose logs --tail=20
fi 