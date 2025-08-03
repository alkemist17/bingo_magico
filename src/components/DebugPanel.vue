<template>
  <div class="bg-yellow-50 border border-yellow-300 rounded-lg p-4 mb-4">
    <h3 class="font-semibold text-yellow-800 mb-2">🐛 Debug Panel</h3>
    
    <div class="space-y-2 text-sm">
      <!-- Estado del juego -->
      <div class="flex justify-between">
        <span>Estado del juego:</span>
        <span :class="bingoStore.isGameActive ? 'text-green-600' : 'text-red-600'">
          {{ bingoStore.isGameActive ? 'Activo' : 'Inactivo' }}
        </span>
      </div>
      
      <!-- Cartón válido -->
      <div class="flex justify-between">
        <span>Cartón válido:</span>
        <span :class="isCartonValid ? 'text-green-600' : 'text-red-600'">
          {{ isCartonValid ? 'Sí' : 'No' }}
        </span>
      </div>
      
      <!-- Modo de juego -->
      <div class="flex justify-between">
        <span>Modo de juego:</span>
        <span class="text-blue-600">{{ bingoStore.gameMode }}</span>
      </div>
      
      <!-- Espacio libre -->
      <div class="flex justify-between">
        <span>Espacio libre:</span>
        <span class="text-purple-600">
          {{ bingoStore.freeSpacePosition ? 'Sí' : 'No' }}
        </span>
      </div>
      
      <!-- Celdas vacías -->
      <div class="flex justify-between">
        <span>Celdas vacías:</span>
        <span class="text-orange-600">{{ emptyCellsCount }}</span>
      </div>
      
      <!-- Información de múltiples cartones -->
      <div class="flex justify-between">
        <span>Cartones totales:</span>
        <span class="text-purple-600">{{ bingoStore.cartones.length }}</span>
      </div>
      
      <div class="flex justify-between">
        <span>Cartón actual:</span>
        <span class="text-blue-600">{{ bingoStore.currentCartonIndex + 1 }}</span>
      </div>
      
      <!-- Detalles de celdas vacías -->
      <div v-if="emptyCells.length > 0" class="mt-2">
        <span class="text-orange-600">Celdas vacías:</span>
        <div class="text-xs text-gray-600">
          <span v-for="cell in emptyCells" :key="`${cell.row}-${cell.col}`" class="mr-2">
            ({{ cell.row }},{{ cell.col }})
          </span>
        </div>
      </div>
    </div>
    
    <!-- Botones de debug -->
            <div class="mt-4 space-x-2">
          <button @click="forceStartGame" class="btn-primary text-xs">
            Forzar Inicio
          </button>
          <button @click="generateTestCarton" class="btn-secondary text-xs">
            Generar Test
          </button>
          <button @click="clearCarton" class="btn-danger text-xs">
            Limpiar
          </button>

          <button @click="resetEverything" class="btn-danger text-xs">
            Resetear Todo
          </button>
        </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()

// Verificar si el cartón es válido
const isCartonValid = computed(() => {
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      const cell = bingoStore.carton[row][col]
      const isFreeSpace = bingoStore.isFreeSpaceCell(row, col)
      
      // Permitir que la celda central (2,2) esté vacía (columna N, fila 3)
      const isCenterCell = row === 2 && col === 2
      
      if (!cell && !isFreeSpace && !isCenterCell) {
        return false
      }
    }
  }
  return true
})

// Contar celdas vacías
const emptyCells = computed(() => {
  const empty = []
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      const cell = bingoStore.carton[row][col]
      const isFreeSpace = bingoStore.isFreeSpaceCell(row, col)
      const isCenterCell = row === 2 && col === 2
      
      if (!cell && !isFreeSpace && !isCenterCell) {
        empty.push({ row, col })
      }
    }
  }
  return empty
})

const emptyCellsCount = computed(() => emptyCells.value.length)

// Forzar inicio del juego
function forceStartGame() {
  bingoStore.isGameActive = true
  bingoStore.hasWon = false
  console.log('Juego forzado a iniciar')
}

// Generar cartón de prueba
function generateTestCarton() {
  bingoStore.carton = bingoStore.createTestCarton()
  console.log('Cartón de prueba generado')
}

// Limpiar cartón
function clearCarton() {
  bingoStore.carton = bingoStore.createEmptyCarton()
  bingoStore.freeSpacePosition = null
  console.log('Cartón limpiado')
}



// Resetear todo
function resetEverything() {
  if (confirm('¿Estás seguro de que quieres resetear todo? Esto eliminará todos los cartones y volverá a empezar con uno solo.')) {
    bingoStore.resetEverything()
    console.log('Todo reseteado')
  }
}
</script> 