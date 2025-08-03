<template>
  <div class="bg-white rounded-lg shadow-sm p-6">
    <h2 class="text-xl font-semibold text-gray-800 mb-4">
      🎯 Configuración de Bolas
    </h2>
    
    <div class="space-y-4">
      <!-- Configuración actual -->
      <div class="p-4 bg-blue-50 rounded-lg">
        <h3 class="font-semibold text-blue-800 mb-2">Configuración Actual</h3>
        <div class="space-y-2 text-sm text-blue-700">
          <div class="flex justify-between">
            <span>Número de bolas:</span>
            <span class="font-semibold">{{ bingoStore.maxBalls }}</span>
          </div>
          <div class="flex justify-between">
            <span>Rango válido:</span>
            <span class="font-semibold">1 - {{ bingoStore.maxBalls }}</span>
          </div>
          <div class="flex justify-between">
            <span>Bolas por columna:</span>
            <span class="font-semibold">{{ Math.ceil(bingoStore.maxBalls / 5) }}</span>
          </div>
        </div>
      </div>

      <!-- Configuración de bolas -->
      <div class="space-y-3">
        <label class="block text-sm font-medium text-gray-700">
          Número de Bolas:
        </label>
        <div class="flex gap-2">
          <input
            v-model.number="newMaxBalls"
            type="number"
            min="25"
            max="999"
            class="flex-1 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-bingo-blue focus:border-transparent"
            placeholder="Ej: 75, 90, 85"
          />
          <button
            @click="updateMaxBalls"
            :disabled="!isValidNewMaxBalls || newMaxBalls === bingoStore.maxBalls"
            class="px-4 py-2 bg-bingo-blue text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Aplicar
          </button>
        </div>
        <p class="text-xs text-gray-500">
          💡 Configura el número total de bolas para el juego. Los números en los cartones deben estar entre 1 y este valor.
        </p>
      </div>

      <!-- Presets comunes -->
      <div class="space-y-2">
        <label class="block text-sm font-medium text-gray-700">
          Presets Comunes:
        </label>
        <div class="flex flex-wrap gap-2">
          <button
            v-for="preset in commonPresets"
            :key="preset.value"
            @click="setPreset(preset.value)"
            :class="[
              'px-3 py-1 text-sm rounded-lg border transition-colors',
              bingoStore.maxBalls === preset.value
                ? 'bg-bingo-blue text-white border-bingo-blue'
                : 'bg-gray-100 text-gray-700 border-gray-300 hover:bg-gray-200'
            ]"
          >
            {{ preset.name }} ({{ preset.value }})
          </button>
        </div>
      </div>

      <!-- Distribución de columnas -->
      <div v-if="showColumnDistribution" class="p-4 bg-green-50 rounded-lg">
        <h3 class="font-semibold text-green-800 mb-2">Distribución de Columnas</h3>
        <div class="grid grid-cols-5 gap-2 text-xs">
          <div
            v-for="(column, index) in columnDistribution"
            :key="index"
            class="p-2 bg-white rounded border"
          >
            <div class="font-semibold text-center mb-1">{{ getColumnLetter(index) }}</div>
            <div class="text-center text-gray-600">
              {{ column.start }} - {{ column.end }}
            </div>
          </div>
        </div>
      </div>

      <!-- Advertencias -->
      <div v-if="warnings.length > 0" class="p-3 bg-yellow-50 border border-yellow-200 rounded-lg">
        <div class="flex items-start gap-2">
          <span class="text-yellow-600">⚠️</span>
          <div class="text-sm text-yellow-800">
            <p class="font-medium mb-1">Advertencias:</p>
            <ul class="list-disc list-inside space-y-1">
              <li v-for="warning in warnings" :key="warning">{{ warning }}</li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()
const newMaxBalls = ref(bingoStore.maxBalls)

// Presets comunes de bingo
const commonPresets = [
  { name: 'Bingo 75', value: 75, description: 'Estándar americano' },
  { name: 'Bingo 90', value: 90, description: 'Estándar europeo' },
  { name: 'Bingo 80', value: 80, description: 'Variante común' },
  { name: 'Bingo 85', value: 85, description: 'Variante personalizada' },
  { name: 'Bingo 100', value: 100, description: 'Variante extendida' }
]

// Validar nuevo número de bolas
const isValidNewMaxBalls = computed(() => {
  const num = parseInt(newMaxBalls.value)
  return !isNaN(num) && num >= 25 && num <= 999
})

// Distribución de columnas
const columnDistribution = computed(() => {
  const distribution = []
  for (let col = 0; col < 5; col++) {
    distribution.push(bingoStore.getColumnRange(col))
  }
  return distribution
})

// Mostrar distribución si es diferente a 75
const showColumnDistribution = computed(() => {
  return bingoStore.maxBalls !== 75
})

// Obtener letra de columna
function getColumnLetter(index) {
  const letters = ['B', 'I', 'N', 'G', 'O']
  return letters[index]
}

// Advertencias sobre la configuración
const warnings = computed(() => {
  const warnings = []
  
  // Verificar si hay números fuera de rango en los cartones
  let hasInvalidNumbers = false
  bingoStore.cartones.forEach(carton => {
    for (let row = 0; row < 5; row++) {
      for (let col = 0; col < 5; col++) {
        const cell = carton.carton[row][col]
        if (cell && cell !== 'FREE' && cell !== '') {
          const num = parseInt(cell)
          if (!isNaN(num) && !bingoStore.isValidBingoNumber(num)) {
            hasInvalidNumbers = true
          }
        }
      }
    }
  })
  
  if (hasInvalidNumbers) {
    warnings.push('Algunos cartones contienen números fuera del rango válido')
  }
  
  // Verificar si el juego está activo
  if (bingoStore.isGameActive) {
    warnings.push('Cambiar el número de bolas durante el juego puede afectar la validación')
  }
  
  return warnings
})

// Actualizar número de bolas
function updateMaxBalls() {
  if (isValidNewMaxBalls.value) {
    const oldMaxBalls = bingoStore.maxBalls
    bingoStore.maxBalls = parseInt(newMaxBalls.value)
    
    console.log(`🎯 Número de bolas actualizado de ${oldMaxBalls} a ${bingoStore.maxBalls}`)
    
    // Mostrar confirmación
    alert(`Número de bolas actualizado a ${bingoStore.maxBalls}`)
  }
}

// Establecer preset
function setPreset(value) {
  newMaxBalls.value = value
  updateMaxBalls()
}

// Sincronizar con el store
watch(() => bingoStore.maxBalls, (newValue) => {
  newMaxBalls.value = newValue
})
</script> 