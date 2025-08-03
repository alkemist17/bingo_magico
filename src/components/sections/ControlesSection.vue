<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h1 class="text-2xl font-bold text-bingo-blue mb-2">
        ⚙️ Controles del Juego
      </h1>
      <p class="text-gray-600">
        Configura el modo de juego, inicia partidas y gestiona el estado del bingo.
      </p>
    </div>

    <!-- Balls Configuration -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        🎯 Configuración de Bolas
      </h2>
      <BallsConfiguration />
    </div>

    <!-- Game Controls -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h2 class="text-xl font-semibold text-gray-800 mb-4">
        🎮 Controles Principales
      </h2>
      <GameControls />
    </div>

    <!-- Game Status -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <!-- Current Status -->
      <div class="bg-white rounded-lg shadow-sm p-6">
        <h2 class="text-xl font-semibold text-gray-800 mb-4">
          📊 Estado Actual
        </h2>
        <div class="space-y-3">
          <div class="flex justify-between items-center">
            <span class="text-gray-600">Estado del juego:</span>
            <span :class="bingoStore.isGameActive ? 'text-green-600' : 'text-gray-500'">
              {{ bingoStore.isGameActive ? '🟢 Activo' : '⏸️ Pausado' }}
            </span>
          </div>
          <div class="flex justify-between items-center">
            <span class="text-gray-600">Total cartones:</span>
            <span class="font-semibold text-blue-600">
              {{ bingoStore.cartones.length }}
            </span>
          </div>
          <div class="flex justify-between items-center">
            <span class="text-gray-600">Números marcados:</span>
            <span class="font-semibold text-purple-600">
              {{ bingoStore.markedNumbers.size }}
            </span>
          </div>
          <div class="flex justify-between items-center">
            <span class="text-gray-600">Modo de juego:</span>
            <span class="font-semibold text-orange-600">
              {{ getGameModeName(bingoStore.gameMode) }}
            </span>
          </div>
        </div>
      </div>

      <!-- Quick Actions -->
      <div class="bg-white rounded-lg shadow-sm p-6">
        <h2 class="text-xl font-semibold text-gray-800 mb-4">
          ⚡ Acciones Rápidas
        </h2>
        <div class="space-y-3">
          <button
            @click="startNewGame"
            :disabled="!isCartonValid"
            class="w-full px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            🎮 Iniciar Nueva Ronda
          </button>
          <button
            @click="resetGame"
            class="w-full px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700"
          >
            🔄 Resetear Juego
          </button>

          <button
            @click="resetEverything"
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
          >
            🗑️ Resetear Todo
          </button>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useBingoStore } from '../../stores/bingoStore'
import GameControls from '../GameControls.vue'
import BallsConfiguration from '../BallsConfiguration.vue'

const bingoStore = useBingoStore()

// Computed properties
const isCartonValid = computed(() => {
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      const cell = bingoStore.carton[row][col]
      const isFreeSpace = bingoStore.isFreeSpaceCell(row, col)
      const isCenterCell = row === 2 && col === 2
      
      if (!cell && !isFreeSpace && !isCenterCell) {
        return false
      }
    }
  }
  return true
})



// Methods
function getGameModeName(mode) {
  const modes = {
    'horizontal': 'Línea Horizontal',
    'vertical': 'Línea Vertical',
    'diagonal': 'Diagonal',
    'letter-l': 'Letra L',
    'letter-x': 'Letra X',
    'letter-z': 'Letra Z',
    'letter-n': 'Letra N',
    'full-house': 'Cartón Lleno'
  }
  return modes[mode] || mode
}

function startNewGame() {
  if (isCartonValid.value) {
    bingoStore.isGameActive = true
    bingoStore.hasWon = false
  }
}

function resetGame() {
  bingoStore.resetGame()
}



function resetEverything() {
  if (confirm('¿Estás seguro de que quieres resetear todo? Esto eliminará todos los cartones y volverá a empezar con uno solo.')) {
    bingoStore.resetEverything()
  }
}
</script> 