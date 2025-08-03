<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h1 class="text-2xl font-bold text-bingo-blue mb-2">
        🎮 Jugar Bingo
      </h1>
      <p class="text-gray-600">
        Visualiza tus cartones y marca los números anunciados. Los números se marcan automáticamente en todos los cartones. Para crear o editar cartones, ve a "Gestión de Cartones".
      </p>
    </div>



    <!-- 1. Marcar Números -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        🔢 Marcar Números
      </h2>
      
      <!-- Estado del juego -->
      <div v-if="!bingoStore.isGameActive" class="mb-4 p-3 bg-yellow-50 border border-yellow-200 rounded-lg">
        <div class="flex items-center gap-2">
          <span class="text-yellow-600">⚠️</span>
          <div>
            <p class="text-sm font-medium text-yellow-800">El juego no está activo</p>
            <p class="text-xs text-yellow-700">Ve a "⚙️ Controles del Juego" y haz clic en "Empezar Ronda"</p>
          </div>
        </div>
      </div>
      
      <div class="max-w-md">
        <div class="flex gap-2">
          <input
            v-model="numberInput"
            @keyup.enter="markNumber"
            type="text"
            placeholder="Ej: B12, G47, 12, 47"
            :disabled="!bingoStore.isGameActive"
            class="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-bingo-blue focus:border-transparent disabled:opacity-50 disabled:cursor-not-allowed"
          />
          <button
            @click="markNumber"
            :disabled="!numberInput.trim() || !bingoStore.isGameActive"
            class="px-6 py-2 bg-bingo-blue text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Marcar
          </button>
        </div>
        <p class="text-sm text-gray-500 mt-2">
          Puedes usar formato "B12", "G47" o simplemente "12", "47"
        </p>
        <p class="text-xs text-blue-600 mt-1">
          💡 <strong>Consejo:</strong> Asegúrate de que el juego esté activo en "Controles del Juego"
        </p>
      </div>
    </div>

    <!-- 2. Números Anunciados -->
    <div v-if="bingoStore.announcedNumbers.length > 0" class="bg-white rounded-lg shadow-sm p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        📝 Números Anunciados
      </h2>
      <div class="flex flex-wrap gap-2">
        <span
          v-for="number in bingoStore.announcedNumbers"
          :key="number"
          class="bg-blue-100 text-blue-800 px-3 py-1 rounded-full text-sm font-medium"
        >
          {{ number }}
        </span>
      </div>
    </div>

    <!-- 3. Todos los Cartones -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        🎯 Todos los Cartones
      </h2>
      <div class="space-y-4">
        <div class="flex justify-between items-center">
          <span class="text-sm text-gray-600">
            Mostrando {{ bingoStore.cartones.length }} cartones
          </span>
          <div class="flex gap-2">
            <button
              @click="setCurrentCarton(index)"
              v-for="(carton, index) in bingoStore.cartones"
              :key="carton.id"
              :class="[
                'px-3 py-1 text-xs rounded-lg border transition-colors',
                bingoStore.currentCartonIndex === index
                  ? 'bg-bingo-blue text-white border-bingo-blue'
                  : 'bg-gray-100 text-gray-700 border-gray-300 hover:bg-gray-200'
              ]"
            >
              {{ carton.name }}
            </button>
          </div>
        </div>
        
        <!-- Grid de cartones -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
            v-for="(carton, index) in bingoStore.cartones"
            :key="carton.id"
            class="border rounded-lg p-4"
            :class="[
              bingoStore.currentCartonIndex === index ? 'border-bingo-blue bg-blue-50' : 'border-gray-200'
            ]"
          >
            <!-- Header del cartón -->
            <div class="flex justify-between items-center mb-3">
              <h3 class="font-semibold text-gray-800">{{ carton.name }}</h3>
              <div class="flex items-center gap-2">
                <span class="text-xs px-2 py-1 rounded bg-green-100 text-green-800">
                  Activo
                </span>
                <span
                  v-if="bingoStore.currentCartonIndex === index"
                  class="text-xs bg-bingo-blue text-white px-2 py-1 rounded"
                >
                  Actual
                </span>
              </div>
            </div>
            
            <!-- Cartón de bingo -->
            <div class="grid grid-cols-5 gap-1 mb-3">
              <div
                v-for="(row, rowIndex) in carton.carton"
                :key="rowIndex"
                class="contents"
              >
                <div
                  v-for="(cell, colIndex) in row"
                  :key="colIndex"
                  :class="[
                    'w-8 h-8 flex items-center justify-center text-xs font-medium border rounded',
                    getCellClass(index, rowIndex, colIndex, cell)
                  ]"
                >
                  <span v-if="cell === 'FREE'" class="text-xs font-bold">FREE</span>
                  <span v-else-if="isCenterCell(rowIndex, colIndex) && !cell" class="text-xs text-gray-400">-</span>
                  <span v-else>{{ cell || '·' }}</span>
                </div>
              </div>
            </div>
            
            <!-- Estadísticas del cartón -->
            <div class="text-xs text-gray-600">
              <div class="flex justify-between">
                <span>Marcados:</span>
                <span class="font-semibold">{{ getMarkedCount(index) }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useBingoStore } from '../../stores/bingoStore'

const bingoStore = useBingoStore()
const numberInput = ref('')

function markNumber() {
  if (numberInput.value.trim()) {
    console.log('🔢 Intentando marcar número:', numberInput.value.trim())
    console.log('🎮 Estado del juego:', bingoStore.isGameActive)
    console.log('📋 Cartones disponibles:', bingoStore.cartones.length)
    
    // Procesar el input para manejar formatos como "B12", "G47", etc.
    let processedNumber = numberInput.value.trim().toUpperCase()
    
    // Si es formato B12, G47, etc., extraer solo el número
    if (processedNumber.match(/^[BINGO]\d+$/)) {
      processedNumber = processedNumber.substring(1)
      console.log(`🔄 Formato detectado, número extraído: ${processedNumber}`)
    }
    
    // Validar que sea un número válido
    const num = parseInt(processedNumber)
    if (isNaN(num) || num < 1 || num > 75) {
      console.log(`❌ Número inválido: ${processedNumber}`)
      alert(`Por favor, ingresa un número válido (1-75) o formato B12, G47, etc.`)
      return
    }
    
    console.log(`✅ Número procesado: ${processedNumber}`)
    const result = bingoStore.markNumber(processedNumber)
    console.log('✅ Resultado del marcado:', result)
    
    if (result === true) {
      numberInput.value = ''
      console.log('✅ Número marcado exitosamente')
    } else if (result === 'already_announced') {
      console.log(`⚠️ El número ${processedNumber} ya fue anunciado anteriormente`)
      alert(`El número ${processedNumber} ya fue anunciado anteriormente`)
    } else if (result === 'invalid_number') {
      console.log(`❌ El número ${processedNumber} está fuera del rango válido (1-${bingoStore.maxBalls})`)
      alert(`El número ${processedNumber} está fuera del rango válido (1-${bingoStore.maxBalls})`)
    } else {
      console.log('❌ No se pudo marcar el número')
      if (!bingoStore.isGameActive) {
        console.log('⚠️ El juego no está activo. Ve a "Controles del Juego" y haz clic en "Empezar Ronda"')
        alert('El juego no está activo. Ve a "Controles del Juego" y haz clic en "Empezar Ronda"')
      } else {
        console.log(`⚠️ El número ${processedNumber} no se encuentra en ningún cartón`)
        alert(`El número ${processedNumber} no se encuentra en ningún cartón`)
      }
    }
  }
}

// Cambiar cartón actual
function setCurrentCarton(index) {
  bingoStore.setCurrentCarton(index)
}

// Verificar si es celda central
function isCenterCell(row, col) {
  return row === 2 && col === 2
}

// Obtener clase CSS para celda
function getCellClass(cartonIndex, row, col, cell) {
  const key = `${cartonIndex}-${row}-${col}`
  const isMarked = bingoStore.markedNumbers.has(key)
  const isFreeSpace = bingoStore.isFreeSpaceCell(row, col)
  const isCenterEmpty = isCenterCell(row, col) && !cell
  
  if (isMarked) {
    return 'bg-green-500 text-white border-green-600'
  } else if (isFreeSpace) {
    return 'bg-purple-200 text-purple-800 border-purple-300'
  } else if (isCenterEmpty) {
    return 'bg-gray-100 text-gray-400 border-gray-200'
  } else {
    return 'bg-white text-gray-800 border-gray-300'
  }
}

// Contar números marcados en un cartón
function getMarkedCount(cartonIndex) {
  let count = 0
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      const key = `${cartonIndex}-${row}-${col}`
      if (bingoStore.markedNumbers.has(key)) {
        count++
      }
    }
  }
  return count
}
</script> 