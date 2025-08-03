<template>
  <div class="bg-white rounded-lg shadow-lg p-6">
    <h2 class="text-2xl font-bold text-bingo-blue mb-6">
      🎮 Controles del Juego
    </h2>

    <!-- Selección de modo de juego -->
    <div class="mb-6">
      <h3 class="font-semibold mb-3">Modo de Victoria:</h3>
      <div class="grid grid-cols-2 gap-2">
        <button
          v-for="mode in gameModes"
          :key="mode.value"
          @click="selectGameMode(mode.value)"
          :class="[
            'p-3 rounded-lg border-2 text-sm font-medium transition-all',
            bingoStore.gameMode === mode.value
              ? 'border-bingo-blue bg-blue-50 text-bingo-blue'
              : 'border-gray-200 hover:border-gray-300'
          ]"
        >
          <div class="text-lg mb-1">{{ mode.icon }}</div>
          <div>{{ mode.name }}</div>
        </button>
      </div>
    </div>

    <!-- Configuración específica para líneas horizontales -->
    <div v-if="bingoStore.gameMode === 'horizontal'" class="mb-6 p-4 bg-blue-50 rounded-lg">
      <h3 class="font-semibold mb-3 text-blue-800">📏 Configurar Líneas Horizontales:</h3>
      <p class="text-sm text-blue-700 mb-3">Selecciona qué filas (1-5) deben completarse para ganar:</p>
      <div class="flex flex-wrap gap-2">
        <label
          v-for="row in 5"
          :key="row"
          class="flex items-center gap-2 cursor-pointer"
        >
          <input
            type="checkbox"
            :value="row - 1"
            v-model="bingoStore.selectedHorizontalLines"
            class="w-4 h-4 text-blue-600"
          />
          <span class="text-sm font-medium">Fila {{ row }}</span>
        </label>
      </div>
      <p class="text-xs text-blue-600 mt-2">
        💡 Ejemplo: Marca "Fila 1" y "Fila 5" para ganar con la primera y última fila
      </p>
    </div>

    <!-- Configuración específica para líneas verticales -->
    <div v-if="bingoStore.gameMode === 'vertical'" class="mb-6 p-4 bg-green-50 rounded-lg">
      <h3 class="font-semibold mb-3 text-green-800">📐 Configurar Líneas Verticales:</h3>
      <p class="text-sm text-green-700 mb-3">Selecciona qué columnas (B-I-N-G-O) deben completarse para ganar:</p>
      <div class="flex flex-wrap gap-2">
        <label
          v-for="(letter, index) in ['B', 'I', 'N', 'G', 'O']"
          :key="letter"
          class="flex items-center gap-2 cursor-pointer"
        >
          <input
            type="checkbox"
            :value="index"
            v-model="bingoStore.selectedVerticalColumns"
            class="w-4 h-4 text-green-600"
          />
          <span class="text-sm font-medium">Columna {{ letter }}</span>
        </label>
      </div>
      <p class="text-xs text-green-600 mt-2">
        💡 Ejemplo: Marca "Columna B" y "Columna G" para ganar con las columnas B y G
      </p>
    </div>

    <!-- Vista previa del patrón -->
    <div class="mb-6 p-4 bg-gray-50 rounded-lg">
      <h3 class="font-semibold mb-3">Vista Previa del Patrón:</h3>
      <div class="grid grid-cols-5 gap-1 w-32 h-32 mx-auto">
        <div
          v-for="(row, rowIndex) in patternPreview"
          :key="rowIndex"
          class="contents"
        >
          <div
            v-for="(cell, colIndex) in row"
            :key="colIndex"
            :class="[
              'w-6 h-6 rounded border',
              cell ? 'bg-bingo-blue border-blue-600' : 'bg-white border-gray-300'
            ]"
          ></div>
        </div>
      </div>
    </div>

    <!-- Controles del juego -->
    <div class="space-y-4">
      <!-- Botón de inicio/reset -->
      <div class="flex gap-2">
        <button
          v-if="!bingoStore.isGameActive"
          @click="startGame"
          :disabled="!isCartonValid"
          class="flex-1 btn-success"
        >
          🎮 Empezar Ronda
        </button>
        <button
          v-else
          @click="resetGame"
          class="flex-1 btn-danger"
        >
          🔄 Resetear Ronda
        </button>
      </div>

      <!-- Entrada de números -->
      <div v-if="bingoStore.isGameActive" class="space-y-3">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Número Anunciado:
          </label>
          <div class="flex gap-2">
            <input
              v-model="numberInput"
              type="text"
              placeholder="Ej: B12, G47"
              class="flex-1 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-bingo-blue focus:border-transparent"
              @keyup.enter="markNumber"
            />
            <button
              @click="markNumber"
              :disabled="!numberInput.trim()"
              class="btn-primary"
            >
              Marcar
            </button>
          </div>
        </div>

        <!-- Botón de marcar espacio libre -->
        <button
          v-if="bingoStore.freeSpacePosition"
          @click="markFreeSpace"
          :disabled="bingoStore.isCellMarked(2, 2)"
          class="w-full btn-secondary"
        >
          🎯 Marcar Espacio Libre
        </button>
      </div>
    </div>

    <!-- Estadísticas del juego -->
    <div class="mt-6 p-4 bg-blue-50 rounded-lg">
      <h3 class="font-semibold text-blue-800 mb-2">Estadísticas:</h3>
      <div class="space-y-2 text-sm text-blue-700">
        <div class="flex justify-between">
          <span>Números marcados:</span>
          <span class="font-semibold">{{ bingoStore.markedNumbers.size }}</span>
        </div>
        <div class="flex justify-between">
          <span>Números anunciados:</span>
          <span class="font-semibold">{{ bingoStore.announcedNumbers.length }}</span>
        </div>
        <div class="flex justify-between">
          <span>Estado:</span>
          <span class="font-semibold">
            {{ bingoStore.isGameActive ? 'Activo' : 'Pausado' }}
          </span>
        </div>
      </div>
    </div>

    <!-- Mensaje de error -->
    <div v-if="errorMessage" class="mt-4 p-3 bg-red-100 border border-red-300 rounded-lg">
      <div class="text-red-800 text-sm">{{ errorMessage }}</div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()
const numberInput = ref('')
const errorMessage = ref('')

// Modos de juego disponibles
const gameModes = [
  { value: 'horizontal', name: 'Línea Horizontal', icon: '➖' },
  { value: 'vertical', name: 'Línea Vertical', icon: '➡️' },
  { value: 'diagonal', name: 'Diagonal', icon: '↘️' },
  { value: 'square', name: 'Cuadrado', icon: '⬜' },
  { value: 'letter-l', name: 'Letra L', icon: 'L' },
  { value: 'letter-x', name: 'Letra X', icon: 'X' },
  { value: 'letter-z', name: 'Letra Z', icon: 'Z' },
  { value: 'letter-n', name: 'Letra N', icon: 'N' },
  { value: 'full-house', name: 'Cartón Lleno', icon: '🏠' }
]

// Verificar si el cartón es válido
const isCartonValid = computed(() => {
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      const cell = bingoStore.carton[row][col]
      const isFreeSpace = bingoStore.isFreeSpaceCell(row, col)
      
      // Permitir que la celda central (2,2) esté vacía (columna N, fila 3)
      const isCenterCell = row === 2 && col === 2
      
      if (!cell && !isFreeSpace && !isCenterCell) {
        console.log(`Celda vacía encontrada en (${row}, ${col})`)
        return false
      }
    }
  }
  return true
})

// Vista previa del patrón seleccionado
const patternPreview = computed(() => {
  const pattern = Array(5).fill(null).map(() => Array(5).fill(false))
  
  switch (bingoStore.gameMode) {
    case 'horizontal':
      // Marcar filas seleccionadas
      bingoStore.selectedHorizontalLines.forEach(row => {
        for (let col = 0; col < 5; col++) {
          pattern[row][col] = true
        }
      })
      break
      
    case 'vertical':
      // Marcar columnas seleccionadas
      bingoStore.selectedVerticalColumns.forEach(col => {
        for (let row = 0; row < 5; row++) {
          pattern[row][col] = true
        }
      })
      break
      
    case 'diagonal':
      // Marcar diagonal principal
      for (let i = 0; i < 5; i++) {
        pattern[i][i] = true
      }
      break
      
    case 'square':
      // Marcar cuadrado: borde externo completo
      // Borde superior (fila 0)
      for (let col = 0; col < 5; col++) {
        pattern[0][col] = true
      }
      // Borde inferior (fila 4)
      for (let col = 0; col < 5; col++) {
        pattern[4][col] = true
      }
      // Borde izquierdo (columna 0, filas 1-3)
      for (let row = 1; row < 4; row++) {
        pattern[row][0] = true
      }
      // Borde derecho (columna 4, filas 1-3)
      for (let row = 1; row < 4; row++) {
        pattern[row][4] = true
      }
      break
      
    case 'letter-l':
      // Marcar L: primera columna + última fila
      for (let row = 0; row < 5; row++) {
        pattern[row][0] = true
      }
      for (let col = 1; col < 5; col++) {
        pattern[4][col] = true
      }
      break
      
    case 'letter-x':
      // Marcar X: ambas diagonales
      for (let i = 0; i < 5; i++) {
        pattern[i][i] = true
        pattern[i][4-i] = true
      }
      break
      
    case 'letter-z':
      // Marcar Z: primera fila + diagonal secundaria + última fila
      for (let col = 0; col < 5; col++) {
        pattern[0][col] = true
        pattern[4][col] = true
      }
      for (let i = 1; i < 4; i++) {
        pattern[i][4-i] = true
      }
      break
      
    case 'letter-n':
      // Marcar N: primera columna + diagonal principal + última columna
      for (let row = 0; row < 5; row++) {
        pattern[row][0] = true
        pattern[row][4] = true
      }
      for (let i = 1; i < 4; i++) {
        pattern[i][i] = true
      }
      break
      
    case 'full-house':
      // Marcar todo el cartón
      for (let row = 0; row < 5; row++) {
        for (let col = 0; col < 5; col++) {
          pattern[row][col] = true
        }
      }
      break
  }
  
  return pattern
})

// Seleccionar modo de juego
function selectGameMode(mode) {
  console.log('🎮 selectGameMode llamado con:', mode)
  console.log('🏆 Estado de hasWon antes:', bingoStore.hasWon)
  bingoStore.gameMode = mode
  bingoStore.hasWon = false
  
  // Resetear configuraciones específicas según el modo
  if (mode === 'horizontal') {
    bingoStore.selectedHorizontalLines = [0] // Primera fila por defecto
    console.log('📏 Configuración horizontal reseteada a fila 1')
  } else if (mode === 'vertical') {
    bingoStore.selectedVerticalColumns = [0] // Primera columna (B) por defecto
    console.log('📐 Configuración vertical reseteada a columna B')
  }
  
  console.log('🏆 Estado de hasWon después:', bingoStore.hasWon)
}

// Iniciar juego
function startGame() {
  console.log('🎮 Intentando iniciar juego...')
  console.log('🏆 Estado de hasWon antes:', bingoStore.hasWon)
  console.log('🎮 Estado de isGameActive antes:', bingoStore.isGameActive)
  console.log('✅ isCartonValid:', isCartonValid.value)
  console.log('📋 Cartón actual:', bingoStore.carton)
  
  if (!isCartonValid.value) {
    errorMessage.value = 'Por favor, completa el cartón antes de iniciar el juego.'
    console.log('❌ Cartón no válido, juego no iniciado')
    return
  }
  
  bingoStore.isGameActive = true
  bingoStore.hasWon = false
  errorMessage.value = ''
  console.log('✅ Juego iniciado exitosamente')
  console.log('🏆 Estado de hasWon después:', bingoStore.hasWon)
  console.log('🎮 Estado de isGameActive después:', bingoStore.isGameActive)
}

// Resetear juego
function resetGame() {
  bingoStore.resetGame()
  numberInput.value = ''
  errorMessage.value = ''
}

// Marcar número
function markNumber() {
  if (!numberInput.value.trim()) return
  
  const input = numberInput.value.trim().toUpperCase()
  let number = input
  
  // Procesar formato B12, G47, etc.
  if (input.match(/^[BINGO]\d+$/)) {
    number = input.substring(1)
  }
  
  // Validar que sea un número válido
  const num = parseInt(number)
  if (isNaN(num) || !bingoStore.isValidBingoNumber(num)) {
    errorMessage.value = `Por favor, ingresa un número válido (1-${bingoStore.maxBalls}) o formato B12, G47, etc.`
    return
  }
  
  // Intentar marcar el número
  const success = bingoStore.markNumber(number)
  if (success) {
    numberInput.value = ''
    errorMessage.value = ''
  } else {
    errorMessage.value = `El número ${number} no se encuentra en tu cartón.`
  }
}

// Marcar espacio libre
function markFreeSpace() {
  if (bingoStore.freeSpacePosition) {
    // Usar el formato correcto para múltiples cartones
    bingoStore.cartones.forEach((cartonObj, index) => {
      const key = `${index}-2-2`
      bingoStore.markedNumbers.add(key)
    })
    bingoStore.announcedNumbers.push('FREE')
    bingoStore.checkVictory()
  }
}

// Limpiar mensaje de error cuando cambie el input
watch(numberInput, () => {
  if (errorMessage.value) {
    errorMessage.value = ''
  }
})
</script> 