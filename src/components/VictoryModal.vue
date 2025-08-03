<template>
  <div v-if="bingoStore.hasWon && bingoStore.isGameActive" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
    <div class="bg-white rounded-lg shadow-xl max-w-md w-full p-8 text-center animate-bounce-in">
      <!-- Confeti animado -->
      <div class="absolute inset-0 overflow-hidden pointer-events-none">
        <div
          v-for="i in 20"
          :key="i"
          class="absolute animate-pulse-slow"
          :style="{
            left: Math.random() * 100 + '%',
            top: Math.random() * 100 + '%',
            animationDelay: Math.random() * 2 + 's',
            animationDuration: (Math.random() * 2 + 1) + 's'
          }"
        >
          {{ ['🎉', '🎊', '⭐', '🎈', '🏆'][Math.floor(Math.random() * 5)] }}
        </div>
      </div>

      <!-- Contenido del modal -->
      <div class="relative z-10">
        <!-- Icono de victoria -->
        <div class="text-8xl mb-6 animate-pulse">
          🎉
        </div>

        <!-- Título -->
        <h2 class="text-3xl font-bold text-bingo-blue mb-4">
          ¡BINGO!
        </h2>

        <!-- Mensaje -->
        <p class="text-lg text-gray-700 mb-6">
          ¡Felicitaciones! Has completado el patrón:
        </p>

        <!-- Patrón completado -->
        <div class="mb-6 p-4 bg-blue-50 rounded-lg">
          <div class="text-xl font-bold text-bingo-blue mb-2">
            {{ getGameModeName() }}
          </div>
          <div class="grid grid-cols-5 gap-1 w-24 h-24 mx-auto">
            <div
              v-for="(row, rowIndex) in completedPattern"
              :key="rowIndex"
              class="contents"
            >
              <div
                v-for="(cell, colIndex) in row"
                :key="colIndex"
                :class="[
                  'w-4 h-4 rounded border',
                  cell ? 'bg-green-500 border-green-600' : 'bg-white border-gray-300'
                ]"
              ></div>
            </div>
          </div>
        </div>

        <!-- Estadísticas de la victoria -->
        <div class="mb-6 p-4 bg-green-50 rounded-lg">
          <div class="text-sm text-green-700 space-y-1">
            <div class="flex justify-between">
              <span>Números marcados:</span>
              <span class="font-semibold">{{ bingoStore.markedNumbers.size }}</span>
            </div>
            <div class="flex justify-between">
              <span>Números anunciados:</span>
              <span class="font-semibold">{{ bingoStore.announcedNumbers.length }}</span>
            </div>
            <div class="flex justify-between">
              <span>Tiempo de juego:</span>
              <span class="font-semibold">{{ gameTime }}</span>
            </div>
          </div>
        </div>

        <!-- Botones de acción -->
        <div class="flex gap-3">
          <button
            @click="playAgain"
            class="flex-1 btn-success"
          >
            🎮 Jugar Otra Vez
          </button>
          <button
            @click="closeModal"
            class="flex-1 btn-secondary"
          >
            ✖️ Cerrar
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()
const startTime = ref(null)
const gameTime = ref('00:00')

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

// Patrón completado para mostrar
const completedPattern = computed(() => {
  const pattern = Array(5).fill(null).map(() => Array(5).fill(false))
  
  // Buscar el cartón que ganó
  let winningCartonIndex = -1
  for (let i = 0; i < bingoStore.cartones.length; i++) {
    if (bingoStore.checkCartonVictory(bingoStore.cartones[i].carton, i)) {
      winningCartonIndex = i
      break
    }
  }
  
  if (winningCartonIndex === -1) return pattern
  
  switch (bingoStore.gameMode) {
    case 'horizontal':
      // Mostrar la fila que se completó
      for (let row = 0; row < 5; row++) {
        let isRowComplete = true
        for (let col = 0; col < 5; col++) {
          const key = `${winningCartonIndex}-${row}-${col}`
          if (!bingoStore.markedNumbers.has(key) && !bingoStore.isFreeSpaceCell(row, col)) {
            isRowComplete = false
            break
          }
        }
        if (isRowComplete) {
          for (let col = 0; col < 5; col++) {
            pattern[row][col] = true
          }
          break
        }
      }
      break
      
    case 'vertical':
      // Mostrar la columna que se completó
      for (let col = 0; col < 5; col++) {
        let isColComplete = true
        for (let row = 0; row < 5; row++) {
          const key = `${winningCartonIndex}-${row}-${col}`
          if (!bingoStore.markedNumbers.has(key) && !bingoStore.isFreeSpaceCell(row, col)) {
            isColComplete = false
            break
          }
        }
        if (isColComplete) {
          for (let row = 0; row < 5; row++) {
            pattern[row][col] = true
          }
          break
        }
      }
      break
      
    case 'diagonal':
      // Mostrar la diagonal que se completó
      let diagonal1Complete = true
      let diagonal2Complete = true
      
      for (let i = 0; i < 5; i++) {
        const key1 = `${winningCartonIndex}-${i}-${i}`
        const key2 = `${winningCartonIndex}-${i}-${4-i}`
        if (!bingoStore.markedNumbers.has(key1) && !bingoStore.isFreeSpaceCell(i, i)) {
          diagonal1Complete = false
        }
        if (!bingoStore.markedNumbers.has(key2) && !bingoStore.isFreeSpaceCell(i, 4-i)) {
          diagonal2Complete = false
        }
      }
      
      if (diagonal1Complete) {
        for (let i = 0; i < 5; i++) {
          pattern[i][i] = true
        }
      } else if (diagonal2Complete) {
        for (let i = 0; i < 5; i++) {
          pattern[i][4-i] = true
        }
      }
      break
      
    case 'letter-l':
      // Mostrar L
      for (let row = 0; row < 5; row++) {
        pattern[row][0] = true
      }
      for (let col = 1; col < 5; col++) {
        pattern[4][col] = true
      }
      break
      
    case 'letter-x':
      // Mostrar X
      for (let i = 0; i < 5; i++) {
        pattern[i][i] = true
        pattern[i][4-i] = true
      }
      break
      
    case 'letter-z':
      // Mostrar Z
      for (let col = 0; col < 5; col++) {
        pattern[0][col] = true
        pattern[4][col] = true
      }
      for (let i = 1; i < 4; i++) {
        pattern[i][4-i] = true
      }
      break
      
    case 'letter-n':
      // Mostrar N
      for (let row = 0; row < 5; row++) {
        pattern[row][0] = true
        pattern[row][4] = true
      }
      for (let i = 1; i < 4; i++) {
        pattern[i][i] = true
      }
      break
      
    case 'full-house':
      // Mostrar todo el cartón
      for (let row = 0; row < 5; row++) {
        for (let col = 0; col < 5; col++) {
          pattern[row][col] = true
        }
      }
      break
  }
  
  return pattern
})

// Jugar otra vez
function playAgain() {
  bingoStore.resetGame()
  startTime.value = Date.now()
}

// Cerrar modal
function closeModal() {
  bingoStore.hasWon = false
}

// Calcular tiempo de juego
function updateGameTime() {
  if (startTime.value) {
    const elapsed = Math.floor((Date.now() - startTime.value) / 1000)
    const minutes = Math.floor(elapsed / 60)
    const seconds = elapsed % 60
    gameTime.value = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`
  }
}

// Inicializar tiempo cuando se monta el componente
onMounted(() => {
  startTime.value = Date.now()
  const interval = setInterval(updateGameTime, 1000)
  
  // Limpiar intervalo cuando se desmonte
  return () => clearInterval(interval)
})
</script> 