<template>
  <div class="bg-white rounded-lg shadow-lg p-6">
    <h2 class="text-2xl font-bold text-bingo-blue mb-6">
      ✏️ Configurar Cartón Manualmente
    </h2>

    <!-- Configuración Manual -->
    <div class="space-y-4">
      <div class="grid grid-cols-5 gap-2 mb-4">
        <div
          v-for="(row, rowIndex) in bingoStore.carton"
          :key="rowIndex"
          class="contents"
        >
          <input
            v-for="(cell, colIndex) in row"
            :key="colIndex"
            :value="cell"
            @input="updateCell(rowIndex, colIndex, $event.target.value)"
            type="text"
            class="w-full p-2 text-center border rounded bg-white"
            :placeholder="getPlaceholder(rowIndex, colIndex)"
            :class="{ 'border-red-300': !isValidBingoNumber(rowIndex, colIndex, cell) }"
          />
        </div>
      </div>

      <!-- Opción de espacio libre -->
      <div class="flex items-center gap-3 p-3 bg-purple-50 rounded-lg">
        <input
          type="checkbox"
          id="freeSpace"
          v-model="hasFreeSpace"
          @change="toggleFreeSpace"
          class="w-4 h-4 text-purple-600"
        />
        <label for="freeSpace" class="text-sm font-medium text-purple-800">
          Incluir espacio libre (centro)
        </label>
      </div>

      <div class="flex gap-2">
        <button @click="clearCarton" class="btn-secondary">Limpiar</button>
        <button @click="generateRandomCarton" class="btn-primary">Generar Aleatorio</button>
        <button @click="applyToCurrentCarton" class="btn-success">✅ Aplicar al Cartón Actual</button>
        <button @click="createNewCartonFromSetup" class="btn-primary">➕ Crear Nuevo Cartón</button>
      </div>
    </div>

    <!-- Información de rangos -->
    <div class="mt-6 p-4 bg-blue-50 rounded-lg">
      <h3 class="font-semibold text-blue-800 mb-2">Rangos de números ({{ bingoStore.maxBalls }} bolas):</h3>
      <div class="text-sm text-blue-700 space-y-1">
        <div v-for="(range, index) in columnRanges" :key="index">
          <strong>{{ getColumnLetter(index) }}:</strong> {{ range.start }}-{{ range.end }}
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()
const hasFreeSpace = ref(false)

// Obtener placeholder según la columna
function getPlaceholder(row, col) {
  const range = bingoStore.getColumnRange(col)
  return `${range.start}-${range.end}`
}

// Obtener letra de columna
function getColumnLetter(index) {
  const letters = ['B', 'I', 'N', 'G', 'O']
  return letters[index]
}

// Rangos de columnas dinámicos
const columnRanges = computed(() => {
  const ranges = []
  for (let col = 0; col < 5; col++) {
    ranges.push(bingoStore.getColumnRange(col))
  }
  return ranges
})

// Validar número de bingo
function isValidBingoNumber(row, col, value) {
  if (!value) {
    // Permitir vacío solo en la celda central (2,2)
    const isCenterCell = row === 2 && col === 2
    return isCenterCell
  }
  
  const num = parseInt(value)
  if (isNaN(num)) return false
  
  // Usar la validación del store que considera el número de bolas configurado
  return bingoStore.isValidNumberForColumn(num, col)
}

// Limpiar cartón
function clearCarton() {
  bingoStore.updateCurrentCarton(bingoStore.createEmptyCarton())
  bingoStore.freeSpacePosition = null
  hasFreeSpace.value = false
}

// Generar cartón aleatorio
function generateRandomCarton() {
  const newCarton = bingoStore.createEmptyCarton()
  const ranges = [
    { min: 1, max: 15 },
    { min: 16, max: 30 },
    { min: 31, max: 45 },
    { min: 46, max: 60 },
    { min: 61, max: 75 }
  ]
  
  for (let col = 0; col < 5; col++) {
    const usedNumbers = new Set()
    for (let row = 0; row < 5; row++) {
      let number
      do {
        number = Math.floor(Math.random() * (ranges[col].max - ranges[col].min + 1)) + ranges[col].min
      } while (usedNumbers.has(number))
      usedNumbers.add(number)
      newCarton[row][col] = number.toString()
    }
  }
  
  // Agregar espacio libre si está marcado
  if (hasFreeSpace.value) {
    bingoStore.freeSpacePosition = { row: 2, col: 2 }
    newCarton[2][2] = 'FREE'
  }
  
  bingoStore.updateCurrentCarton(newCarton)
}

// Actualizar celda individual
function updateCell(row, col, value) {
  bingoStore.updateCartonCell(row, col, value)
}

// Alternar espacio libre
function toggleFreeSpace() {
  const newCarton = JSON.parse(JSON.stringify(bingoStore.carton))
  if (hasFreeSpace.value) {
    bingoStore.freeSpacePosition = { row: 2, col: 2 }
    newCarton[2][2] = 'FREE'
  } else {
    bingoStore.freeSpacePosition = null
    newCarton[2][2] = ''
  }
  bingoStore.updateCurrentCarton(newCarton)
}

// Aplicar configuración al cartón actual
function applyToCurrentCarton() {
  // La configuración ya está aplicada automáticamente
  // Solo mostrar confirmación
  alert('✅ Configuración aplicada al cartón actual')
  console.log('✅ Configuración aplicada al cartón:', bingoStore.cartones[bingoStore.currentCartonIndex]?.name)
}

// Crear nuevo cartón desde la configuración actual
function createNewCartonFromSetup() {
  // Crear nuevo cartón
  bingoStore.addCarton()
  
  // Obtener el índice del nuevo cartón
  const newIndex = bingoStore.cartones.length - 1
  
  // Aplicar la configuración actual al nuevo cartón
  const currentConfig = JSON.parse(JSON.stringify(bingoStore.carton))
  bingoStore.cartones[newIndex].carton = currentConfig
  
  // Cambiar al nuevo cartón
  bingoStore.setCurrentCarton(newIndex)
  
  console.log('✅ Nuevo cartón creado desde configuración')
  alert('✅ Nuevo cartón creado y seleccionado')
}
</script> 