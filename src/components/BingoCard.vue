<template>
  <div class="bg-white rounded-lg shadow-lg p-6">
    <h2 class="text-2xl font-bold text-bingo-blue mb-6 text-center">
      🎯 Cartón de Bingo
    </h2>

    <!-- Encabezados de columnas -->
    <div class="grid grid-cols-5 gap-2 mb-2">
      <div
        v-for="letter in ['B', 'I', 'N', 'G', 'O']"
        :key="letter"
        class="text-center font-bold text-lg py-2"
        :class="getColumnColor(letter)"
      >
        {{ letter }}
      </div>
    </div>

    <!-- Grilla del cartón -->
    <div class="grid grid-cols-5 gap-2">
      <div
        v-for="(row, rowIndex) in bingoStore.carton"
        :key="rowIndex"
        class="contents"
      >
        <div
          v-for="(cell, colIndex) in row"
          :key="colIndex"
          @click="toggleCell(rowIndex, colIndex)"
          :class="[
            'bingo-cell',
            {
              'marked': bingoStore.isCellMarked(rowIndex, colIndex),
              'free-space': bingoStore.isFreeSpaceCell(rowIndex, colIndex),
              'center-empty': isCenterCell(rowIndex, colIndex) && !cell,
              'cursor-pointer': bingoStore.isGameActive
            }
          ]"
        >
          <span v-if="cell === 'FREE'" class="text-xs font-bold">FREE</span>
          <span v-else-if="isCenterCell(rowIndex, colIndex) && !cell" class="text-xs text-gray-400">-</span>
          <span v-else>{{ cell || '·' }}</span>
        </div>
      </div>
    </div>

    <!-- Información del juego -->
    <div class="mt-6 space-y-4">
      <!-- Estado del juego -->
      <div class="text-center">
        <div v-if="bingoStore.isGameActive" class="text-green-600 font-semibold">
          🎮 Juego Activo
        </div>
        <div v-else class="text-gray-500">
          ⏸️ Juego Pausado
        </div>
      </div>

      <!-- Información de cartones -->
      <div class="bg-blue-50 rounded-lg p-4">
        <h3 class="font-semibold mb-2">Cartones:</h3>
        <div class="grid grid-cols-2 gap-2 text-sm">
          <div>
            <span class="font-semibold">Actual:</span>
            <span class="text-bingo-blue">{{ bingoStore.currentCarton?.name }}</span>
          </div>
          <div>
            <span class="font-semibold">Total:</span>
            <span class="text-green-600">{{ bingoStore.cartones.length }}</span>
          </div>
        </div>
      </div>

      <!-- Números marcados -->
      <div v-if="bingoStore.announcedNumbers.length > 0" class="bg-gray-50 rounded-lg p-4">
        <h3 class="font-semibold mb-2">Números anunciados:</h3>
        <div class="flex flex-wrap gap-2">
          <span
            v-for="number in bingoStore.announcedNumbers"
            :key="number"
            class="bg-blue-100 text-blue-800 px-2 py-1 rounded text-sm font-medium"
          >
            {{ number }}
          </span>
        </div>
      </div>

      <!-- Contador de números marcados -->
      <div class="text-center">
        <div class="text-2xl font-bold text-bingo-blue">
          {{ bingoStore.markedNumbers.size }}
        </div>
        <div class="text-sm text-gray-600">números marcados</div>
      </div>
    </div>

    <!-- Indicador de victoria -->
    <div v-if="bingoStore.hasWon" class="mt-4 p-4 bg-yellow-100 border border-yellow-300 rounded-lg text-center">
      <div class="text-2xl mb-2">🎉</div>
      <div class="text-lg font-bold text-yellow-800">¡BINGO!</div>
      <div class="text-sm text-yellow-700">
        Has completado el patrón: {{ getGameModeName() }}
      </div>
    </div>
  </div>
</template>

<script setup>
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()

// Verificar si es celda central
function isCenterCell(row, col) {
  return row === 2 && col === 2
}

// Obtener color de columna
function getColumnColor(letter) {
  const colors = {
    'B': 'text-bingo-blue',
    'I': 'text-bingo-red',
    'N': 'text-bingo-green',
    'G': 'text-bingo-yellow',
    'O': 'text-bingo-purple'
  }
  return colors[letter] || 'text-gray-700'
}

// Alternar celda (para marcar/desmarcar manualmente)
function toggleCell(row, col) {
  if (!bingoStore.isGameActive) return
  
  const key = `${row}-${col}`
  if (bingoStore.markedNumbers.has(key)) {
    bingoStore.markedNumbers.delete(key)
  } else {
    bingoStore.markedNumbers.add(key)
  }
  
  // Verificar victoria después de marcar
  bingoStore.checkVictory()
}

// Obtener nombre del modo de juego
function getGameModeName() {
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
  return modes[bingoStore.gameMode] || 'Desconocido'
}
</script> 