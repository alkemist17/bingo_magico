import { defineStore } from 'pinia'
import { ref, computed, watch } from 'vue'

export const useBingoStore = defineStore('bingo', () => {
  // Estado de múltiples cartones (inicialmente 1, agregar según necesidad)
  const cartones = ref([
    { id: 1, name: 'Cartón 1', carton: createTestCarton() }
  ])

  const currentCartonIndex = ref(0)
  const markedNumbers = ref(new Set())
  const announcedNumbers = ref([])
  const gameMode = ref('horizontal')
  const isGameActive = ref(false)
  const hasWon = ref(false)

  // Watcher para rastrear cambios en hasWon
  watch(hasWon, (newValue, oldValue) => {
    console.log(`🏆 hasWon cambió de ${oldValue} a ${newValue}`)
    if (newValue) {
      console.log('🎉 ¡VICTORIA DETECTADA!')
      console.log('🎮 Estado del juego:', isGameActive.value)
      console.log('📋 Cartones activos:', cartones.value.length)
    }
  })
  const freeSpacePosition = ref(null) // {row: 2, col: 2} para el centro

  // Configuración específica para modos de victoria
  const selectedHorizontalLines = ref([0]) // Filas seleccionadas (0-4)
  const selectedVerticalColumns = ref([0]) // Columnas seleccionadas (0-4, donde 0=B, 1=I, 2=N, 3=G, 4=O)

  // Configuración del número de bolas
  const maxBalls = ref(75) // Por defecto 75 bolas (Bingo 75)

  // Computed para el cartón actual
  const carton = computed(() => cartones.value[currentCartonIndex.value]?.carton || createEmptyCarton())
  const currentCarton = computed(() => cartones.value[currentCartonIndex.value])

  // Crear cartón vacío 5x5
  function createEmptyCarton() {
    return Array(5).fill(null).map(() => Array(5).fill(''))
  }

  // Crear cartón de prueba válido
  function createTestCarton() {
    const testCarton = [
      ['1', '16', '31', '46', '61'],
      ['2', '17', '32', '47', '62'],
      ['3', '18', '', '48', '63'],  // Celda central vacía
      ['4', '19', '34', '49', '64'],
      ['5', '20', '35', '50', '65']
    ]
    return testCarton
  }

  // Cambiar cartón actual
  function setCurrentCarton(index) {
    if (index >= 0 && index < cartones.value.length) {
      currentCartonIndex.value = index
    }
  }

  // Actualizar cartón actual
  function updateCurrentCarton(newCarton) {
    if (cartones.value[currentCartonIndex.value]) {
      cartones.value[currentCartonIndex.value].carton = JSON.parse(JSON.stringify(newCarton))
    }
  }

  // Actualizar celda específica del cartón actual
  function updateCartonCell(row, col, value) {
    if (cartones.value[currentCartonIndex.value]) {
      cartones.value[currentCartonIndex.value].carton[row][col] = value
    }
  }

  // Agregar nuevo cartón
  function addCarton(customName = null) {
    const newId = getNextCartonId()
    const newCarton = {
      id: newId,
      name: customName || `Cartón ${newId}`,
      carton: createTestCarton()
    }
    cartones.value.push(newCarton)
  }

  // Obtener siguiente ID único
  function getNextCartonId() {
    if (cartones.value.length === 0) return 1
    return Math.max(...cartones.value.map(c => c.id)) + 1
  }

  // Eliminar cartón
  function removeCarton(index) {
    console.log('🔍 removeCarton llamado con índice:', index)
    console.log('📊 Cartones antes de eliminar:', cartones.value.length)
    console.log('🎯 Índice actual antes de eliminar:', currentCartonIndex.value)

    if (cartones.value.length > 1) {
      console.log('✅ Condición válida: hay más de 1 cartón')

      // Limpiar números marcados del cartón que se va a eliminar
      const keysToRemove = []
      for (let row = 0; row < 5; row++) {
        for (let col = 0; col < 5; col++) {
          const key = `${index}-${row}-${col}`
          if (markedNumbers.value.has(key)) {
            keysToRemove.push(key)
          }
        }
      }

      console.log('🗑️ Claves a eliminar:', keysToRemove)

      // Eliminar las claves del cartón eliminado
      keysToRemove.forEach(key => markedNumbers.value.delete(key))

      // Eliminar el cartón
      const removedCarton = cartones.value.splice(index, 1)[0]
      console.log('🗑️ Cartón eliminado:', removedCarton.name)

      // Ajustar índice actual si es necesario
      if (currentCartonIndex.value >= cartones.value.length) {
        currentCartonIndex.value = cartones.value.length - 1
        console.log('🔄 Índice actual ajustado a:', currentCartonIndex.value)
      }

      // Reindexar las claves de marcado para los cartones restantes
      const newMarkedNumbers = new Set()
      markedNumbers.value.forEach(key => {
        const parts = key.split('-')
        if (parts.length === 3) {
          const oldCartonIndex = parseInt(parts[0])
          const row = parts[1]
          const col = parts[2]

          if (oldCartonIndex > index) {
            // Ajustar índice para cartones que estaban después del eliminado
            const newCartonIndex = oldCartonIndex - 1
            newMarkedNumbers.add(`${newCartonIndex}-${row}-${col}`)
          } else if (oldCartonIndex < index) {
            // Mantener cartones que estaban antes del eliminado
            newMarkedNumbers.add(key)
          }
        }
      })

      markedNumbers.value = newMarkedNumbers
      console.log('✅ Cartón eliminado exitosamente')
      console.log('📊 Cartones después de eliminar:', cartones.value.length)
      console.log('🎯 Índice actual después de eliminar:', currentCartonIndex.value)
      console.log('📋 Cartón actual después de eliminar:', cartones.value[currentCartonIndex.value]?.name)

      // Forzar reactividad
      cartones.value = [...cartones.value]
    } else {
      console.log('❌ No se puede eliminar: solo hay 1 cartón')
    }
  }



  // Resetear el juego
  function resetGame() {
    markedNumbers.value = new Set()
    announcedNumbers.value = []
    hasWon.value = false
    isGameActive.value = false
  }

  // Resetear todo (cartones, juego, etc.)
  function resetEverything() {
    // Resetear a un solo cartón
    cartones.value = [
      { id: 1, name: 'Cartón 1', carton: createTestCarton() }
    ]
    currentCartonIndex.value = 0
    freeSpacePosition.value = null

    // Resetear juego
    resetGame()
  }

  // Marcar número en todos los cartones
  function markNumber(number) {
    console.log('🎯 markNumber llamado con:', number)
    console.log('🎮 isGameActive:', isGameActive.value)
    console.log('🎯 Número máximo de bolas:', maxBalls.value)

    if (!isGameActive.value) {
      console.log('❌ Juego no activo, no se puede marcar')
      return false
    }

    // Validar que el número esté en el rango válido
    if (!isValidBingoNumber(number)) {
      console.log(`❌ Número ${number} fuera del rango válido (1-${maxBalls.value})`)
      return 'invalid_number'
    }

    // Verificar si el número ya fue anunciado
    if (announcedNumbers.value.includes(number.toString())) {
      console.log(`⚠️ Número ${number} ya fue anunciado anteriormente`)
      return 'already_announced'
    }

    let markedInAnyCarton = false
    console.log('📋 Buscando número en', cartones.value.length, 'cartones')

    // Marcar en todos los cartones
    cartones.value.forEach((cartonObj, index) => {
      console.log(`🔍 Buscando en cartón ${index}:`, cartonObj.name)
      const position = findNumberInCarton(number, cartonObj.carton)
      if (position) {
        const key = `${index}-${position.row}-${position.col}`
        // Verificar si ya está marcado en este cartón
        if (markedNumbers.value.has(key)) {
          console.log(`⚠️ Número ${number} ya está marcado en cartón ${index}`)
        } else {
          markedNumbers.value.add(key)
          markedInAnyCarton = true
          console.log(`✅ Número ${number} marcado en cartón ${index} en posición (${position.row}, ${position.col})`)
        }
      } else {
        console.log(`❌ Número ${number} no encontrado en cartón ${index}`)
      }
    })

    if (markedInAnyCarton) {
      announcedNumbers.value.push(number)
      console.log(`📝 Número ${number} agregado a anunciados`)
      // Verificar victoria en todos los cartones
      checkVictory()
      return true
    }

    console.log(`❌ Número ${number} no encontrado en ningún cartón`)
    return false
  }

  // Buscar número en un cartón específico
  function findNumberInCarton(number, cartonData = null) {
    const targetCarton = cartonData || carton.value
    console.log(`🔍 Buscando número "${number}" en cartón:`, targetCarton)

    // Limpiar y normalizar el número de entrada
    const cleanNumber = number.toString().trim()
    console.log(`🧹 Número limpio: "${cleanNumber}"`)

    for (let row = 0; row < 5; row++) {
      for (let col = 0; col < 5; col++) {
        const cellValue = targetCarton[row][col]
        console.log(`📍 Celda (${row}, ${col}): "${cellValue}"`)

        // Comparar con el valor de la celda
        if (cellValue && cellValue.toString() === cleanNumber) {
          console.log(`✅ Número encontrado en posición (${row}, ${col})`)
          return { row, col }
        }
      }
    }

    console.log(`❌ Número "${cleanNumber}" no encontrado en el cartón`)
    return null
  }

  // Verificar si un número está marcado en un cartón específico
  function isNumberMarkedInCarton(cartonIndex, row, col) {
    const key = `${cartonIndex}-${row}-${col}`
    return markedNumbers.value.has(key)
  }

  // Verificar condiciones de victoria en todos los cartones
  function checkVictory() {
    console.log('🏆 checkVictory llamado')
    console.log('🎮 Estado actual de hasWon:', hasWon.value)
    console.log('🎮 Estado actual de isGameActive:', isGameActive.value)
    console.log('🎮 Modo de juego actual:', gameMode.value)
    console.log('📊 Números marcados:', markedNumbers.value.size)

    // Solo verificar victoria si el juego está activo
    if (!isGameActive.value) {
      console.log('❌ Juego no activo, no verificando victoria')
      hasWon.value = false
      return
    }

    hasWon.value = false

    cartones.value.forEach((cartonObj, index) => {
      console.log(`🔍 Verificando victoria en cartón ${index}:`, cartonObj.name)
      console.log(`📋 Cartón ${index}:`, cartonObj.carton)

      const victoryResult = checkCartonVictory(cartonObj.carton, index)
      console.log(`🎯 Resultado de victoria para cartón ${index}:`, victoryResult)

      if (victoryResult) {
        hasWon.value = true
        console.log(`🎉 ¡VICTORIA! Cartón ${index} ha ganado`)
      }
    })

    console.log('🏆 Estado final de hasWon:', hasWon.value)
  }

  // Verificar victoria en un cartón específico
  function checkCartonVictory(cartonData, cartonIndex) {
    switch (gameMode.value) {
      case 'horizontal':
        return checkHorizontalLines(cartonData, cartonIndex)
      case 'vertical':
        return checkVerticalLines(cartonData, cartonIndex)
      case 'diagonal':
        return checkDiagonalLines(cartonData, cartonIndex)
      case 'square':
        return checkSquare(cartonData, cartonIndex)
      case 'letter-l':
        return checkLetterL(cartonData, cartonIndex)
      case 'letter-x':
        return checkLetterX(cartonData, cartonIndex)
      case 'letter-z':
        return checkLetterZ(cartonData, cartonIndex)
      case 'letter-n':
        return checkLetterN(cartonData, cartonIndex)
      case 'full-house':
        return checkFullHouse(cartonData, cartonIndex)
    }
    return false
  }

  // Verificar líneas horizontales
  function checkHorizontalLines(cartonData, cartonIndex) {
    console.log(`📏 Verificando líneas horizontales para cartón ${cartonIndex}`)
    console.log(`📏 Filas seleccionadas:`, selectedHorizontalLines.value)

    // Verificar solo las filas seleccionadas
    for (const row of selectedHorizontalLines.value) {
      let markedInRow = 0
      console.log(`📏 Verificando fila ${row}`)

      for (let col = 0; col < 5; col++) {
        const key = `${cartonIndex}-${row}-${col}`
        const isMarked = markedNumbers.value.has(key)
        const isFree = isFreeSpace(row, col)

        if (isMarked || isFree) {
          markedInRow++
          console.log(`✅ Celda (${row}, ${col}) marcada o libre`)
        } else {
          console.log(`❌ Celda (${row}, ${col}) no marcada`)
        }
      }

      console.log(`📏 Fila ${row}: ${markedInRow}/5 celdas marcadas`)
      if (markedInRow === 5) {
        console.log(`🎉 ¡VICTORIA! Fila ${row} completada`)
        return true
      }
    }
    console.log(`❌ No hay victoria en líneas horizontales`)
    return false
  }

  // Verificar líneas verticales
  function checkVerticalLines(cartonData, cartonIndex) {
    // Verificar solo las columnas seleccionadas
    for (const col of selectedVerticalColumns.value) {
      let markedInCol = 0
      for (let row = 0; row < 5; row++) {
        const key = `${cartonIndex}-${row}-${col}`
        if (markedNumbers.value.has(key) || isFreeSpace(row, col)) {
          markedInCol++
        }
      }
      if (markedInCol === 5) return true
    }
    return false
  }

  // Verificar diagonales
  function checkDiagonalLines(cartonData, cartonIndex) {
    // Diagonal principal (0,0) a (4,4)
    let markedInDiagonal1 = 0
    for (let i = 0; i < 5; i++) {
      const key = `${cartonIndex}-${i}-${i}`
      if (markedNumbers.value.has(key) || isFreeSpace(i, i)) {
        markedInDiagonal1++
      }
    }
    if (markedInDiagonal1 === 5) return true

    // Diagonal secundaria (0,4) a (4,0)
    let markedInDiagonal2 = 0
    for (let i = 0; i < 5; i++) {
      const key = `${cartonIndex}-${i}-${4 - i}`
      if (markedNumbers.value.has(key) || isFreeSpace(i, 4 - i)) {
        markedInDiagonal2++
      }
    }
    return markedInDiagonal2 === 5
  }

  // Verificar cuadrado (borde externo completo)
  function checkSquare(cartonData, cartonIndex) {
    // Verificar borde superior (fila 0)
    for (let col = 0; col < 5; col++) {
      const key = `${cartonIndex}-0-${col}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(0, col)) {
        return false
      }
    }

    // Verificar borde inferior (fila 4)
    for (let col = 0; col < 5; col++) {
      const key = `${cartonIndex}-4-${col}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(4, col)) {
        return false
      }
    }

    // Verificar borde izquierdo (columna 0, filas 1-3)
    for (let row = 1; row < 4; row++) {
      const key = `${cartonIndex}-${row}-0`
      if (!markedNumbers.value.has(key) && !isFreeSpace(row, 0)) {
        return false
      }
    }

    // Verificar borde derecho (columna 4, filas 1-3)
    for (let row = 1; row < 4; row++) {
      const key = `${cartonIndex}-${row}-4`
      if (!markedNumbers.value.has(key) && !isFreeSpace(row, 4)) {
        return false
      }
    }

    return true
  }

  // Verificar letra L
  function checkLetterL(cartonData, cartonIndex) {
    console.log(`🔤 Verificando letra L para cartón ${cartonIndex}`)

    // L: primera columna + última fila
    console.log(`🔤 Verificando primera columna (columna 0)`)
    for (let row = 0; row < 5; row++) {
      const key = `${cartonIndex}-${row}-0`
      const isMarked = markedNumbers.value.has(key)
      const isFree = isFreeSpace(row, 0)

      if (!isMarked && !isFree) {
        console.log(`❌ Celda (${row}, 0) no marcada ni libre`)
        return false
      } else {
        console.log(`✅ Celda (${row}, 0) marcada o libre`)
      }
    }

    console.log(`🔤 Verificando última fila (fila 4)`)
    for (let col = 1; col < 5; col++) {
      const key = `${cartonIndex}-4-${col}`
      const isMarked = markedNumbers.value.has(key)
      const isFree = isFreeSpace(4, col)

      if (!isMarked && !isFree) {
        console.log(`❌ Celda (4, ${col}) no marcada ni libre`)
        return false
      } else {
        console.log(`✅ Celda (4, ${col}) marcada o libre`)
      }
    }

    console.log(`🎉 ¡VICTORIA! Letra L completada`)
    return true
  }

  // Verificar letra X
  function checkLetterX(cartonData, cartonIndex) {
    return checkDiagonalLines(cartonData, cartonIndex)
  }

  // Verificar letra Z
  function checkLetterZ(cartonData, cartonIndex) {
    // Z: primera fila + diagonal secundaria + última fila
    for (let col = 0; col < 5; col++) {
      const key = `${cartonIndex}-0-${col}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(0, col)) return false
    }
    for (let i = 1; i < 4; i++) {
      const key = `${cartonIndex}-${i}-${4 - i}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(i, 4 - i)) return false
    }
    for (let col = 0; col < 5; col++) {
      const key = `${cartonIndex}-4-${col}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(4, col)) return false
    }
    return true
  }

  // Verificar letra N
  function checkLetterN(cartonData, cartonIndex) {
    // N: primera columna + diagonal principal + última columna
    for (let row = 0; row < 5; row++) {
      const key = `${cartonIndex}-${row}-0`
      if (!markedNumbers.value.has(key) && !isFreeSpace(row, 0)) return false
    }
    for (let i = 1; i < 4; i++) {
      const key = `${cartonIndex}-${i}-${i}`
      if (!markedNumbers.value.has(key) && !isFreeSpace(i, i)) return false
    }
    for (let row = 0; row < 5; row++) {
      const key = `${cartonIndex}-${row}-4`
      if (!markedNumbers.value.has(key) && !isFreeSpace(row, 4)) return false
    }
    return true
  }

  // Verificar cartón lleno
  function checkFullHouse(cartonData, cartonIndex) {
    for (let row = 0; row < 5; row++) {
      for (let col = 0; col < 5; col++) {
        const key = `${cartonIndex}-${row}-${col}`
        if (!markedNumbers.value.has(key) && !isFreeSpace(row, col)) {
          return false
        }
      }
    }
    return true
  }

  // Verificar si es espacio libre
  function isFreeSpace(row, col) {
    // Por defecto, la celda central (2,2) es espacio libre
    if (row === 2 && col === 2) {
      return true
    }
    // Si hay una posición específica configurada, verificar esa
    if (freeSpacePosition.value) {
      return freeSpacePosition.value.row === row && freeSpacePosition.value.col === col
    }
    return false
  }

  // Validar número según el rango de bolas configurado
  function isValidBingoNumber(number) {
    const num = parseInt(number)
    return !isNaN(num) && num >= 1 && num <= maxBalls.value
  }

  // Obtener rango de números para cada columna según el número de bolas
  function getColumnRange(col) {
    const ballsPerColumn = Math.ceil(maxBalls.value / 5)
    const start = col * ballsPerColumn + 1
    const end = Math.min((col + 1) * ballsPerColumn, maxBalls.value)
    return { start, end }
  }

  // Validar número para una columna específica
  function isValidNumberForColumn(number, col) {
    const num = parseInt(number)
    if (isNaN(num)) return false

    const range = getColumnRange(col)
    return num >= range.start && num <= range.end
  }

  // Computed properties
  const isCellMarked = computed(() => {
    return (row, col) => {
      const key = `${currentCartonIndex.value}-${row}-${col}`
      return markedNumbers.value.has(key)
    }
  })

  const isFreeSpaceCell = computed(() => {
    return (row, col) => isFreeSpace(row, col)
  })



  return {
    // Estado
    cartones,
    currentCartonIndex,
    carton,
    currentCarton,
    markedNumbers,
    announcedNumbers,
    gameMode,
    isGameActive,
    hasWon,
    freeSpacePosition,
    selectedHorizontalLines,
    selectedVerticalColumns,

    // Métodos
    createEmptyCarton,
    createTestCarton,
    setCurrentCarton,
    updateCurrentCarton,
    updateCartonCell,
    addCarton,
    removeCarton,
    getNextCartonId,
    resetGame,
    resetEverything,
    markNumber,
    findNumberInCarton,
    isNumberMarkedInCarton,
    checkVictory,
    checkCartonVictory,
    checkHorizontalLines,
    checkVerticalLines,
    checkDiagonalLines,
    checkSquare,
    checkLetterL,
    checkLetterX,
    checkLetterZ,
    checkLetterN,
    checkFullHouse,
    isFreeSpace,

    // Configuración de bolas
    maxBalls,
    isValidBingoNumber,
    getColumnRange,
    isValidNumberForColumn,

    // Computed
    isCellMarked,
    isFreeSpaceCell
  }
})